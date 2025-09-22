import random
import string

def factorial(n):
    """
    计算给定非负整数n的阶乘
    :param n: 非负整数
    :return: n的阶乘
    """
    if n < 0:
        raise ValueError("阶乘只能计算非负整数")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

def generate_random_filename():
    """生成随机文件名"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"factorial_module_{random_string}.py"

# 测试函数
if __name__ == "__main__":
    # 测试几个值
    test_values = [0, 1, 5, 10]
    for val in test_values:
        print(f"{val}! = {factorial(val)}")