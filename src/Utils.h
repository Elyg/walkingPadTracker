#pragma once

#include <iostream> // for std::ostream

#include <Eigen/Dense>    // for vector, matrix etc.
#include <Eigen/Geometry> // for transform etc.

using Color3f = Eigen::Vector3f;
using Color4f = Eigen::Vector4f;

using Vector3f = Eigen::Vector3f;
using Vector4f = Eigen::Vector4f;

using Matrix3f = Eigen::Affine2f;
using Matrix4f = Eigen::Affine3f;

inline std::ostream& operator<<(std::ostream& os, const Eigen::Affine3f& affine)
{
	// Print the underlying 4x4 matrix
	return os << affine.matrix();
}

inline std::ostream& operator<<(std::ostream& os, const Eigen::Affine2f& affine)
{
	// Print the underlying 3x3 matrix
	return os << affine.matrix();
}

#include <fmt/ostream.h> // for fmt::formatter, ostream_formatter

// For spdlog to be able to print those types
template <>
struct fmt::formatter<Vector3f> : ostream_formatter
{
};

template <>
struct fmt::formatter<Vector4f> : ostream_formatter
{
};

template <>
struct fmt::formatter<Matrix3f> : ostream_formatter
{
};

template <>
struct fmt::formatter<Matrix4f> : ostream_formatter
{
};

namespace Utils
{

namespace Math
{

} // namespace Math

} // namespace Utils