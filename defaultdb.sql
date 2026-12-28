/*
 Navicat Premium Dump SQL

 Source Server         : Linke en linea
 Source Server Type    : MySQL
 Source Server Version : 80011 (8.0.11-TiDB-v8.5.3-serverless)
 Source Host           : gateway01.us-east-1.prod.aws.tidbcloud.com:4000
 Source Schema         : defaultdb

 Target Server Type    : MySQL
 Target Server Version : 80011 (8.0.11-TiDB-v8.5.3-serverless)
 File Encoding         : 65001

 Date: 21/12/2026 18:46:50
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for categoria
-- ----------------------------
DROP TABLE IF EXISTS `categoria`;
CREATE TABLE `categoria`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of categoria
-- ----------------------------

-- ----------------------------
-- Table structure for cliente
-- ----------------------------
DROP TABLE IF EXISTS `cliente`;
CREATE TABLE `cliente`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `telefono` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `email` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 60040 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of cliente
-- ----------------------------
INSERT INTO `cliente` VALUES (1, 'PABLO FABIAN DOMINGUEZ SOLIS', '', '');
INSERT INTO `cliente` VALUES (2, 'Lisset Guadalupe Avila Denis', '', '');
INSERT INTO `cliente` VALUES (3, ' Jaime Guillermo Villalobos Ramos', '', '');
INSERT INTO `cliente` VALUES (4, 'Gilberth Roman Pech Basto', '', '');
INSERT INTO `cliente` VALUES (5, 'Maria Magdalena Aleman Olvera', '', '');
INSERT INTO `cliente` VALUES (6, ' Sergio Lopez', '', '');
INSERT INTO `cliente` VALUES (7, 'Marco Delgado', '', '');
INSERT INTO `cliente` VALUES (8, 'Helen Vázquez', '', '');
INSERT INTO `cliente` VALUES (9, 'Paola Jimenez', '', '');
INSERT INTO `cliente` VALUES (10, ' Gladys Margarita Mijangos Muñoz', '', '');
INSERT INTO `cliente` VALUES (11, ' Mario German Vazquez Mora', '', '');
INSERT INTO `cliente` VALUES (12, 'Jose Juarez', '', '');
INSERT INTO `cliente` VALUES (13, 'Paola Jimenez', '', '');
INSERT INTO `cliente` VALUES (14, 'Mantenimiento Casas De Playa', '', '');
INSERT INTO `cliente` VALUES (15, 'Jose Luis Camara Casanova', '', '');
INSERT INTO `cliente` VALUES (16, 'Davor Alberto Dzib Cabrera', '', '');
INSERT INTO `cliente` VALUES (17, 'Yara Hernandez', '', '');
INSERT INTO `cliente` VALUES (18, 'Ivan Cauich', '', '');
INSERT INTO `cliente` VALUES (19, 'Sigfrido David Queb Montejo', '', '');
INSERT INTO `cliente` VALUES (20, ' Elizabeth De La Cruz', '', '');
INSERT INTO `cliente` VALUES (21, 'Sigfrido David Queb Montejo', '', '');
INSERT INTO `cliente` VALUES (22, 'Francisco Javier Uc Balam', '', '');
INSERT INTO `cliente` VALUES (23, 'Otoniel Ruz Centeno', '', '');
INSERT INTO `cliente` VALUES (24, 'Maria Teresa Espada Pantoja', '', '');
INSERT INTO `cliente` VALUES (25, 'Karleigh Beth Lemay', '', '');
INSERT INTO `cliente` VALUES (26, 'CARMEN ALTAMIRANO CASIMIRO', '', '');
INSERT INTO `cliente` VALUES (27, 'CARMEN ALTAMIRANO CASIMIRO', '', '');
INSERT INTO `cliente` VALUES (28, 'Sergio Lopez', '', '');
INSERT INTO `cliente` VALUES (29, 'Sergio Lopez', '', '');
INSERT INTO `cliente` VALUES (30, ' Karen Gabriela Benites Gonzalez', '', '');
INSERT INTO `cliente` VALUES (31, ' Karen Gabriela Benites Gonzalez', '', '');
INSERT INTO `cliente` VALUES (32, 'Jose Dolores Arguelles Maa', '', '');
INSERT INTO `cliente` VALUES (33, 'Miguel Efrain Candila Lopez', '', '');
INSERT INTO `cliente` VALUES (34, 'Luis Manuel Medina Santos', '', '');
INSERT INTO `cliente` VALUES (35, 'Brenda Yanet Pech Balam', '', '');
INSERT INTO `cliente` VALUES (36, 'Gonzalo Francisco Quen Zarate', '', '');
INSERT INTO `cliente` VALUES (37, 'Reynaldo Flores Valle', '', '');
INSERT INTO `cliente` VALUES (38, 'Jose Camara', '', '');
INSERT INTO `cliente` VALUES (39, 'Gustavo Antonio Canche Gongora', '', '');
INSERT INTO `cliente` VALUES (30040, 'Carol Lisette Barredo', '', '');

-- ----------------------------
-- Table structure for compra
-- ----------------------------
DROP TABLE IF EXISTS `compra`;
CREATE TABLE `compra`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `folio` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `id_proveedor` bigint NULL DEFAULT NULL,
  `fecha` date NULL DEFAULT NULL,
  `subtotal` decimal(10, 2) NULL DEFAULT NULL,
  `total` decimal(10, 2) NULL DEFAULT NULL,
  `estatus` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `folio`(`folio` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of compra
-- ----------------------------

-- ----------------------------
-- Table structure for compra_detalle
-- ----------------------------
DROP TABLE IF EXISTS `compra_detalle`;
CREATE TABLE `compra_detalle`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `id_compra` bigint NOT NULL,
  `id_producto` bigint NOT NULL,
  `cantidad` int NOT NULL,
  `costo_unitario` decimal(10, 2) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of compra_detalle
-- ----------------------------

-- ----------------------------
-- Table structure for cuenta_mercadolibre
-- ----------------------------
DROP TABLE IF EXISTS `cuenta_mercadolibre`;
CREATE TABLE `cuenta_mercadolibre`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `user_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `access_token` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `refresh_token` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `activo` tinyint(1) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of cuenta_mercadolibre
-- ----------------------------

-- ----------------------------
-- Table structure for historial_inventario
-- ----------------------------
DROP TABLE IF EXISTS `historial_inventario`;
CREATE TABLE `historial_inventario`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_producto` bigint NOT NULL,
  `id_ubicacion` bigint NOT NULL,
  `tipo_movimiento` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `cantidad` int NOT NULL,
  `stock_anterior` int NOT NULL,
  `stock_nuevo` int NOT NULL,
  `fecha_movimiento` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `usuario_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `id_producto`(`id_producto` ASC) USING BTREE,
  CONSTRAINT `historial_inventario_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 30009 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of historial_inventario
-- ----------------------------
INSERT INTO `historial_inventario` VALUES (7, 4, 1, 'INGRESO', 8, 0, 8, '2026-11-16 00:42:34', NULL);
INSERT INTO `historial_inventario` VALUES (8, 9, 1, 'INGRESO', 10, 0, 10, '2026-11-16 00:43:01', NULL);

-- ----------------------------
-- Table structure for inventarios
-- ----------------------------
DROP TABLE IF EXISTS `inventarios`;
CREATE TABLE `inventarios`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `id_producto` bigint NOT NULL,
  `id_ubicacion` bigint NULL DEFAULT NULL,
  `existencia` int NOT NULL,
  `apartado` int NOT NULL,
  `fecha_actualizacion` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `unique_producto_ubicacion`(`id_producto` ASC, `id_ubicacion` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 30023 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of inventarios
-- ----------------------------
INSERT INTO `inventarios` VALUES (1, 1, 1, 11, 0, '2026-12-11 16:48:17');
INSERT INTO `inventarios` VALUES (2, 2, 1, 10, 0, '2026-12-11 16:31:53');
INSERT INTO `inventarios` VALUES (3, 3, 1, 5, 0, '2026-12-12 18:54:35');
INSERT INTO `inventarios` VALUES (4, 4, 1, 8, 0, '2026-12-12 16:15:23');
INSERT INTO `inventarios` VALUES (5, 5, 1, 10, 0, '2026-11-23 23:55:54');
INSERT INTO `inventarios` VALUES (6, 6, 1, 9, 0, '2026-12-22 00:41:00');
INSERT INTO `inventarios` VALUES (7, 7, 1, 2, 0, '2026-11-30 23:23:38');
INSERT INTO `inventarios` VALUES (8, 8, 1, 5, 0, '2026-11-23 23:55:54');
INSERT INTO `inventarios` VALUES (9, 9, 1, 8, 0, '2026-12-08 00:53:35');
INSERT INTO `inventarios` VALUES (10, 10, 1, 5, 0, '2026-11-23 23:55:54');
INSERT INTO `inventarios` VALUES (11, 11, 1, 2, 0, '2026-11-30 18:21:27');
INSERT INTO `inventarios` VALUES (12, 12, 1, 6, 0, '2026-12-03 18:33:27');
INSERT INTO `inventarios` VALUES (13, 13, 1, 2, 0, '2026-12-22 00:42:47');

-- ----------------------------
-- Table structure for marca
-- ----------------------------
DROP TABLE IF EXISTS `marca`;
CREATE TABLE `marca`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of marca
-- ----------------------------

-- ----------------------------
-- Table structure for notificacion_ml
-- ----------------------------
DROP TABLE IF EXISTS `notificacion_ml`;
CREATE TABLE `notificacion_ml`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `resource` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `topic` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `received_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of notificacion_ml
-- ----------------------------

-- ----------------------------
-- Table structure for orden_ml
-- ----------------------------
DROP TABLE IF EXISTS `orden_ml`;
CREATE TABLE `orden_ml`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `id_cuenta` bigint NULL DEFAULT NULL,
  `fecha` datetime NULL DEFAULT NULL,
  `total` decimal(10, 2) NULL DEFAULT NULL,
  `estatus` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `order_id`(`order_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of orden_ml
-- ----------------------------

-- ----------------------------
-- Table structure for productos
-- ----------------------------
DROP TABLE IF EXISTS `productos`;
CREATE TABLE `productos`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `sku` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `codigo_barras` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `nombre` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `descripcion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `id_categoria` bigint NULL DEFAULT NULL,
  `id_marca` bigint NULL DEFAULT NULL,
  `modelo` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `condicion` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `precio_costo` decimal(12, 2) NOT NULL,
  `precio_venta` decimal(12, 2) NOT NULL,
  `precio_minimo` decimal(12, 2) NOT NULL,
  `activo` tinyint(1) NOT NULL,
  `fecha_alta` datetime NULL DEFAULT NULL,
  `costo` decimal(10, 2) NULL DEFAULT NULL,
  `precio` decimal(10, 2) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `sku`(`sku` ASC) USING BTREE,
  UNIQUE INDEX `codigo_barras`(`codigo_barras` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 30014 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of productos
-- ----------------------------
INSERT INTO `productos` VALUES (1, 'C-5601', NULL, 'VENTILADOR DE TECHO BLANCO', NULL, NULL, NULL, NULL, 'Nuevo', 0.00, 1895.00, 1895.00, 1, NULL, 0.00, 0.00);
INSERT INTO `productos` VALUES (2, 'C-5601AL BL', NULL, 'VENT. DE TECHO DE ALUMINIO BCO', NULL, NULL, NULL, NULL, 'Nuevo', 0.00, 1995.00, 1995.00, 1, NULL, 0.00, 0.00);
INSERT INTO `productos` VALUES (3, 'C-5601AL GRIS', NULL, 'VENT. DE TECHO DE ALUMINIO GRIS', NULL, NULL, NULL, NULL, 'Nuevo', 0.00, 1995.00, 1995.00, 1, NULL, 0.00, 0.00);
INSERT INTO `productos` VALUES (4, 'C-5601AL CH', NULL, 'VENT. DE TECHO DE ALUMINIO CHOCOLATE', NULL, NULL, NULL, NULL, 'Nuevo', 0.00, 1995.00, 1995.00, 1, NULL, 0.00, 0.00);
INSERT INTO `productos` VALUES (5, 'C-5601L', NULL, 'VENTILADOR DE TECHO BLANCO C/LUZ', NULL, NULL, NULL, NULL, 'Nuevo', 0.00, 1995.00, 1995.00, 1, NULL, 0.00, 0.00);
INSERT INTO `productos` VALUES (6, 'SF-916', NULL, 'VENTILADOR DE PEDESTAL', NULL, NULL, NULL, NULL, 'Nuevo', 0.00, 995.00, 995.00, 1, NULL, 0.00, 0.00);
INSERT INTO `productos` VALUES (7, 'SF-916RC', NULL, 'VENTILADOR DE PEDESTAL C/CONTROL', NULL, NULL, NULL, NULL, 'Nuevo', 0.00, 1095.00, 1095.00, 1, NULL, 0.00, 0.00);
INSERT INTO `productos` VALUES (8, 'WF-416RC', NULL, 'VENTILADOR DE PARED C/CONTROL', NULL, NULL, NULL, NULL, 'Nuevo', 0.00, 1595.00, 1595.00, 1, NULL, 0.00, 0.00);
INSERT INTO `productos` VALUES (9, 'OF-416RC', NULL, 'VENTILADOR ORBITAL C/CONTROL', NULL, NULL, NULL, NULL, 'Nuevo', 0.00, 1675.00, 1675.00, 1, NULL, 0.00, 0.00);
INSERT INTO `productos` VALUES (10, 'SF-425', NULL, 'VENTILADOR INDUSTRIAL PEDESTAL', NULL, NULL, NULL, NULL, 'Nuevo', 0.00, 3995.00, 3995.00, 1, NULL, 0.00, 0.00);
INSERT INTO `productos` VALUES (11, 'WF-425', NULL, 'VENTILADOR INDUSTRIAL PARED', NULL, NULL, NULL, NULL, 'Nuevo', 0.00, 3645.00, 3645.00, 1, NULL, 0.00, 0.00);
INSERT INTO `productos` VALUES (12, 'L-051 B', NULL, 'VENTILADOR DECORATIVO TECHO C/LUZ BLANCO', NULL, NULL, NULL, NULL, 'Nuevo', 0.00, 1995.00, 1995.00, 1, NULL, 0.00, 0.00);
INSERT INTO `productos` VALUES (13, 'L-051 N', NULL, 'VENTILADOR DECORATIVO TECHO C/LUZ NEGRO', NULL, NULL, NULL, NULL, 'Nuevo', 0.00, 1996.00, 1996.00, 1, NULL, 0.00, 0.00);

-- ----------------------------
-- Table structure for proveedor
-- ----------------------------
DROP TABLE IF EXISTS `proveedor`;
CREATE TABLE `proveedor`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `telefono` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `email` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of proveedor
-- ----------------------------

-- ----------------------------
-- Table structure for ubicacion
-- ----------------------------
DROP TABLE IF EXISTS `ubicacion`;
CREATE TABLE `ubicacion`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of ubicacion
-- ----------------------------

-- ----------------------------
-- Table structure for usuario
-- ----------------------------
DROP TABLE IF EXISTS `usuario`;
CREATE TABLE `usuario`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `usuario` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `password_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `rol` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `activo` tinyint(1) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `usuario`(`usuario` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 30002 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of usuario
-- ----------------------------
INSERT INTO `usuario` VALUES (1, 'admin', 'Administrador', 'scrypt:32768:8:1$X50e8ewT4bt3fDlz$fc02ea47642534c9a98ca6b0241f0169369b63df730c4fd2277d214d428ffc0396d1a970a4b1db2c19202ffd9fd3ebe6ebbb08a59f1afd0fcfa01669cedab018', 'ADMIN', 1);

-- ----------------------------
-- Table structure for venta_detalles
-- ----------------------------
DROP TABLE IF EXISTS `venta_detalles`;
CREATE TABLE `venta_detalles`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `id_venta` bigint NOT NULL,
  `id_producto` bigint NOT NULL,
  `cantidad` int NOT NULL,
  `precio_unitario` decimal(12, 2) NOT NULL,
  `costo_unitario` decimal(12, 2) NOT NULL,
  `descuento` decimal(12, 2) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 60106 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of venta_detalles
-- ----------------------------
INSERT INTO `venta_detalles` VALUES (1, 1, 9, 1, 1442.63, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (13, 3, 1, 3, 1700.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (17, 4, 7, 1, 1004.94, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (20, 2, 3, 1, 2623.50, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (21, 2, 4, 2, 2623.50, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (23, 5, 1, 1, 1895.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (26, 9, 13, 1, 1793.63, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (29, 8, 12, 2, 1995.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (30, 8, 9, 1, 1675.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (32, 6, 3, 1, 1995.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (34, 11, 1, 1, 1895.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (35, 12, 7, 2, 1095.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (36, 13, 3, 1, 1995.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (37, 14, 8, 1, 1595.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (38, 15, 13, 1, 1996.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (39, 16, 12, 1, 1995.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (40, 10, 8, 1, 1595.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (41, 17, 8, 1, 1595.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (42, 18, 9, 1, 1675.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (43, 19, 7, 1, 1095.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (47, 21, 1, 2, 1895.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (51, 22, 9, 1, 1675.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (52, 23, 4, 2, 1995.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (53, 24, 7, 1, 1095.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (54, 25, 8, 1, 1595.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (56, 27, 4, 2, 1995.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (57, 28, 9, 2, 1507.50, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (58, 29, 9, 2, 1507.50, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (59, 30, 9, 1, 1675.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (61, 32, 7, 1, 1095.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (63, 33, 9, 1, 1675.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (64, 31, 9, 1, 1675.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (66, 35, 9, 1, 2199.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (67, 36, 8, 1, 2119.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (68, 37, 13, 1, 2589.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (70, 38, 7, 1, 1599.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (72, 20, 9, 1, 2199.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (73, 39, 13, 1, 2589.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (76, 40, 4, 1, 2589.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (86, 7, 4, 2, 1995.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (87, 7, 1, 1, 1895.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (89, 34, 13, 2, 1995.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (91, 26, 11, 3, 3645.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (92, 41, 7, 1, 1599.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (93, 43, 12, 1, 2589.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (94, 42, 4, 1, 2589.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (95, 44, 2, 2, 2589.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (97, 45, 9, 1, 2199.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (100, 48, 1, 1, 2469.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (101, 49, 1, 1, 2469.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (102, 50, 13, 1, 2589.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (103, 51, 4, 1, 2589.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (104, 47, 3, 1, 2589.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (105, 46, 3, 1, 2589.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (30106, 30052, 6, 1, 1399.00, 0.00, 0.00);
INSERT INTO `venta_detalles` VALUES (30107, 30053, 13, 1, 1995.00, 0.00, 0.00);

-- ----------------------------
-- Table structure for ventas
-- ----------------------------
DROP TABLE IF EXISTS `ventas`;
CREATE TABLE `ventas`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `folio` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `id_cliente` bigint NULL DEFAULT NULL,
  `canal` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `subtotal` decimal(12, 2) NULL DEFAULT NULL,
  `descuento` decimal(12, 2) NULL DEFAULT NULL,
  `total` decimal(12, 2) NULL DEFAULT NULL,
  `estatus` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `id_usuario` bigint NULL DEFAULT NULL,
  `fecha` datetime NULL DEFAULT NULL,
  `facturada` tinyint(1) NULL DEFAULT 0,
  `devuelta` tinyint(1) NULL DEFAULT 0,
  `motivo_devolucion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `metodo_pago` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'Efectivo',
  `pagado` tinyint(1) NULL DEFAULT 1,
  `devolucion_penalizada` tinyint(1) NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `folio`(`folio` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 60052 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of ventas
-- ----------------------------
INSERT INTO `ventas` VALUES (1, 'V-20260922004640', 4, 'Mercado Libre', 1442.63, 0.00, 1442.63, 'PAGADA', 1, '2026-08-23 00:46:41', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (2, 'V-20260922005220', NULL, 'Mercado Libre', 7870.50, 0.00, 7870.50, 'PAGADA', 1, '2026-08-18 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (3, 'V-20260922005339', NULL, 'Mostrador', 5100.00, 0.00, 5100.00, 'PAGADA', 1, '2026-08-12 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (4, 'V-20260922005618', NULL, 'Mercado Libre', 1004.94, 0.00, 1004.94, 'PAGADA', 1, '2026-08-29 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (5, 'V-20260922005744', NULL, 'Mostrador', 1895.00, 0.00, 1895.00, 'PAGADA', 1, '2026-09-22 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (6, 'V-20260922010003', NULL, 'Mostrador', 1995.00, 0.00, 1995.00, 'PAGADA', 1, '2026-09-22 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (7, 'V-20260922010216', NULL, 'Mostrador', 5885.00, 0.00, 5885.00, 'PAGADA', 1, '2026-09-22 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (8, 'V-20260922010303', NULL, 'Mostrador', 5665.00, 0.00, 5665.00, 'PAGADA', 1, '2026-09-22 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (9, 'F-00009', NULL, 'Mercado Libre', 1793.63, 0.00, 1793.63, 'COMPLETADA', NULL, '2026-09-22 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (10, 'F-00010', 1, 'Mostrador', 1595.00, 0.00, 1595.00, 'COMPLETADA', NULL, '2026-10-02 00:00:00', 1, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (11, 'F-00011', 2, 'Mercado Libre', 1895.00, 0.00, 1895.00, 'COMPLETADA', NULL, '2026-10-07 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (12, 'F-00012', 3, 'Mercado Libre', 2190.00, 0.00, 2190.00, 'COMPLETADA', NULL, '2026-10-12 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (13, 'F-00013', 4, 'Mercado Libre', 1995.00, 0.00, 1995.00, 'DEVUELTA', NULL, '2026-10-15 00:00:00', 0, 1, 'No encontrado en domicilio', 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (14, 'F-00014', 5, 'Mercado Libre', 1595.00, 0.00, 1595.00, 'COMPLETADA', NULL, '2026-10-16 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (15, 'F-00015', 6, 'Mercado Libre', 1996.00, 0.00, 1996.00, 'COMPLETADA', NULL, '2026-10-17 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (16, 'F-00016', 7, 'Mostrador', 1995.00, 0.00, 1995.00, 'COMPLETADA', NULL, '2026-10-20 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (17, 'F-00017', 8, 'Mercado Libre', 1595.00, 0.00, 1595.00, 'COMPLETADA', NULL, '2026-10-22 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (18, 'F-00018', 9, 'Mercado Libre', 1675.00, 0.00, 1675.00, 'COMPLETADA', NULL, '2026-10-22 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (19, 'F-00019', 10, 'Mercado Libre', 1095.00, 0.00, 1095.00, 'COMPLETADA', NULL, '2026-10-27 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (20, 'F-00020', 11, 'Mercado Libre', 2199.00, 0.00, 2199.00, 'COMPLETADA', NULL, '2026-10-28 00:00:00', 1, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (21, 'F-00021', 12, 'Mercado Libre', 3790.00, 0.00, 3790.00, 'COMPLETADA', NULL, '2026-10-31 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (22, 'F-00022', 13, 'Mercado Libre', 1675.00, 0.00, 1675.00, 'COMPLETADA', NULL, '2026-11-01 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (23, 'F-00023', 14, 'Mercado Libre', 3990.00, 0.00, 3990.00, 'COMPLETADA', NULL, '2026-11-05 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (24, 'F-00024', 15, 'Mercado Libre', 1095.00, 0.00, 1095.00, 'DEVUELTA', NULL, '2026-11-11 00:00:00', 0, 1, 'Error de compra', 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (25, 'F-00025', 16, 'Mercado Libre', 1595.00, 0.00, 1595.00, 'COMPLETADA', NULL, '2026-11-11 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (26, 'F-00026', NULL, 'VENTA_DIRECTA', 10935.00, 0.00, 10935.00, 'COMPLETADA', NULL, '2026-11-10 00:00:00', 1, 0, NULL, 'Crédito', 0, 0);
INSERT INTO `ventas` VALUES (27, 'F-00027', 17, 'Mercado Libre', 3990.00, 0.00, 3990.00, 'COMPLETADA', NULL, '2026-11-16 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (28, 'F-00028', 18, 'Mostrador', 3015.00, 0.00, 3015.00, 'DEVUELTA', NULL, '2026-11-17 00:00:00', 0, 1, 'Error de compra', 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (29, 'F-00029', 18, 'Mostrador', 3015.00, 0.00, 3015.00, 'COMPLETADA', NULL, '2026-11-17 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (30, 'F-00030', 19, 'Mercado Libre', 1675.00, 0.00, 1675.00, 'DEVUELTA', NULL, '2026-11-15 00:00:00', 0, 1, 'Error de compra', 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (31, 'F-00031', 20, 'Mercado Libre', 1675.00, 0.00, 1675.00, 'COMPLETADA', NULL, '2026-11-17 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (32, 'F-00032', 21, 'Mercado Libre', 1095.00, 0.00, 1095.00, 'COMPLETADA', NULL, '2026-11-17 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (33, 'F-00033', 22, 'Mercado Libre', 1675.00, 0.00, 1675.00, 'COMPLETADA', NULL, '2026-11-15 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (34, 'F-00034', NULL, 'Mostrador', 3990.00, 0.00, 3990.00, 'COMPLETADA', NULL, '2026-11-23 00:00:00', 0, 0, NULL, 'Vauchera ML', 1, 0);
INSERT INTO `ventas` VALUES (35, 'F-00035', 23, 'Mercado Libre', 2199.00, 0.00, 2199.00, 'COMPLETADA', NULL, '2026-11-20 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (36, 'F-00036', 24, 'Mercado Libre', 2119.00, 0.00, 2119.00, 'COMPLETADA', NULL, '2026-11-21 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (37, 'F-00037', 25, 'Mercado Libre', 2589.00, 0.00, 2589.00, 'COMPLETADA', NULL, '2026-11-23 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (38, 'F-00038', 27, 'Mercado Libre', 1599.00, 0.00, 1599.00, 'COMPLETADA', NULL, '2026-11-23 00:00:00', 1, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (39, 'F-00039', 29, 'Mercado Libre', 2589.00, 0.00, 2589.00, 'COMPLETADA', NULL, '2026-11-25 00:00:00', 0, 0, NULL, 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (40, 'F-00040', 30, 'Mercado Libre', 2589.00, 0.00, 2589.00, 'DEVUELTA', NULL, '2026-09-11 00:00:00', 0, 1, 'Otro', 'Efectivo', 1, 0);
INSERT INTO `ventas` VALUES (41, 'F-00041', 32, 'Mercado Libre', 1599.00, 0.00, 1599.00, 'COMPLETADA', NULL, '2026-11-25 00:00:00', 0, 0, NULL, 'Tarjeta de Crédito', 1, 0);
INSERT INTO `ventas` VALUES (42, 'F-00042', 33, 'Mercado Libre', 2589.00, 0.00, 2589.00, 'COMPLETADA', NULL, '2026-11-28 00:00:00', 1, 0, NULL, 'Tarjeta de Crédito', 1, 0);
INSERT INTO `ventas` VALUES (43, 'F-00043', 34, 'Mercado Libre', 2589.00, 0.00, 2589.00, 'COMPLETADA', NULL, '2026-12-03 00:00:00', 0, 0, NULL, 'Tarjeta de Crédito', 1, 0);
INSERT INTO `ventas` VALUES (44, 'F-00044', 35, 'Mercado Libre', 5178.00, 0.00, 5178.00, 'DEVUELTA', NULL, '2026-12-05 00:00:00', 0, 1, 'Sin motivo especificado', 'Tarjeta de Crédito', 1, 0);
INSERT INTO `ventas` VALUES (45, 'F-00045', 36, 'Mercado Libre', 2199.00, 0.00, 2199.00, 'COMPLETADA', NULL, '2026-12-06 00:00:00', 0, 0, NULL, 'Mercado Pago', 1, 0);
INSERT INTO `ventas` VALUES (46, 'F-00046', 35, 'Mercado Libre', 2589.00, 0.00, 2589.00, 'COMPLETADA', NULL, '2026-12-09 00:00:00', 1, 0, NULL, 'Tarjeta de Crédito', 1, 0);
INSERT INTO `ventas` VALUES (47, 'F-00047', 35, 'Mercado Libre', 2589.00, 0.00, 2589.00, 'COMPLETADA', NULL, '2026-12-09 00:00:00', 1, 0, NULL, 'Tarjeta de Crédito', 1, 0);
INSERT INTO `ventas` VALUES (48, 'F-00048', 37, 'Mercado Libre', 2469.00, 0.00, 2469.00, 'COMPLETADA', NULL, '2026-12-11 00:00:00', 0, 0, NULL, 'Tarjeta de Crédito', 1, 0);
INSERT INTO `ventas` VALUES (49, 'F-00049', 37, 'Mercado Libre', 2469.00, 0.00, 2469.00, 'DEVUELTA', NULL, '2026-12-11 00:00:00', 0, 1, 'Sin motivo especificado', 'Tarjeta de Crédito', 1, 0);
INSERT INTO `ventas` VALUES (50, 'F-00050', NULL, 'Mercado Libre', 2589.00, 0.00, 2589.00, 'COMPLETADA', NULL, '2026-12-12 00:00:00', 0, 0, NULL, 'Tarjeta de Crédito', 1, 0);
INSERT INTO `ventas` VALUES (51, 'F-00051', 39, 'Mercado Libre', 2589.00, 0.00, 2589.00, 'COMPLETADA', NULL, '2026-12-12 00:00:00', 0, 0, NULL, 'Tarjeta de Crédito', 1, 0);
INSERT INTO `ventas` VALUES (30052, 'F-00052', 30040, 'Mercado Libre', 1399.00, 0.00, 1399.00, 'COMPLETADA', NULL, '2026-12-18 00:00:00', 0, 0, NULL, 'Mercado Pago', 1, 0);
INSERT INTO `ventas` VALUES (30053, 'F-30053', NULL, 'Mostrador', 1995.00, 0.00, 1995.00, 'COMPLETADA', NULL, '2026-12-22 00:00:00', 0, 0, NULL, 'Tarjeta de Crédito', 1, 0);

SET FOREIGN_KEY_CHECKS = 1;
