/**
 * localStorage 工具函数，支持过期时间
 */

// 过期时间：7天（毫秒）
const EXPIRY_TIME = 7 * 24 * 60 * 60 * 1000

/**
 * 设置localStorage项，带过期时间
 * @param {string} key - 存储的键名
 * @param {string} value - 存储的值
 * @param {number} expiryTime - 过期时间（毫秒），默认7天
 */
export function setItemWithExpiry(key, value, expiryTime = EXPIRY_TIME) {
  if (typeof window === 'undefined' || !window.localStorage) {
    return
  }

  const now = Date.now()
  const item = {
    value: value,
    expiry: now + expiryTime
  }

  try {
    window.localStorage.setItem(key, JSON.stringify(item))
  } catch (error) {
    console.error(`设置localStorage失败 [${key}]:`, error)
  }
}

/**
 * 获取localStorage项，自动检查过期
 * @param {string} key - 存储的键名
 * @returns {string|null} 存储的值，如果过期或不存在则返回null
 */
export function getItemWithExpiry(key) {
  if (typeof window === 'undefined' || !window.localStorage) {
    return null
  }

  try {
    const itemStr = window.localStorage.getItem(key)

    // 如果不存在，返回null
    if (!itemStr) {
      return null
    }

    // 尝试解析JSON（兼容旧数据格式）
    let item
    try {
      item = JSON.parse(itemStr)
    } catch (e) {
      // 如果不是JSON格式，可能是旧数据，直接返回
      return itemStr
    }

    // 检查是否有expiry字段（新格式）
    if (item && typeof item === 'object' && 'expiry' in item) {
      const now = Date.now()

      // 如果已过期，删除该项并返回null
      if (now > item.expiry) {
        window.localStorage.removeItem(key)
        console.log(`localStorage项 [${key}] 已过期，已自动清除`)
        return null
      }

      return item.value
    }

    // 旧格式数据，直接返回
    return itemStr
  } catch (error) {
    console.error(`获取localStorage失败 [${key}]:`, error)
    return null
  }
}

/**
 * 移除localStorage项
 * @param {string} key - 存储的键名
 */
export function removeItem(key) {
  if (typeof window === 'undefined' || !window.localStorage) {
    return
  }

  try {
    window.localStorage.removeItem(key)
  } catch (error) {
    console.error(`移除localStorage失败 [${key}]:`, error)
  }
}

/**
 * 清除所有用户认证相关的localStorage项
 */
export function clearAuthItems() {
  removeItem('userId')
  removeItem('userName')
  removeItem('token')
}

/**
 * 检查用户认证信息是否过期
 * @returns {boolean} 如果过期或不存在返回true，否则返回false
 */
export function isAuthExpired() {
  const userId = getItemWithExpiry('userId')
  const userName = getItemWithExpiry('userName')
  const token = getItemWithExpiry('token')

  return !userId && !userName && !token
}

/**
 * 获取用户认证信息
 * @returns {Object} {userId, userName, token}
 */
export function getAuthInfo() {
  return {
    userId: getItemWithExpiry('userId') || '',
    userName: getItemWithExpiry('userName') || '',
    token: getItemWithExpiry('token') || ''
  }
}

/**
 * 设置用户认证信息
 * @param {string} userId - 用户ID
 * @param {string} userName - 用户名
 * @param {string} token - 认证token
 */
export function setAuthInfo(userId, userName, token) {
  if (userId) {
    setItemWithExpiry('userId', userId)
  }
  if (userName) {
    setItemWithExpiry('userName', userName)
  }
  if (token) {
    setItemWithExpiry('token', token)
  }
}


