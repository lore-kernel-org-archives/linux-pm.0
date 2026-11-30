Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044409;
	b=Q7Ew/7DuYIYtXUDxWA5QQm1HniciR1zxGFRzmIpQc11JQ8rYbyCn3qFgedn6cGbR/RHb
	 w6ae564TVNhyEC6bG0XvAKySgiEou+b0rNkoR+JAfVc1d00ozc9xJuSJ7jX5Tgz8fjMt/
	 TuC26Yr0Iozlnq15AV/VXJLZvHpGCEgZzO3Kw1TTCVj0BLpF+GV5Mxe9KK2Qqj4gVd6AF
	 8u5+5+P9Bz91sGFw+dCIFoc1vj5ImkhYVkV9N2+UMEAE0DABth1S7011leM+EGxb/zV0L
	 +zTI1KAbkbeU0MEmOPby83yrJg97wCkyWtWXPNRDtQbJyuW9WtLdCKC9mf0p6ZHyKPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044409;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qigMJwYJwSmzPKROoz1U4IfsxA9zn7vmGbG9BZpv/+I=;
	b=uYNLNjfbyJ/rNXcMvQXuRP55yhj55A7QYcpyaBYl4dSoia7MBhM9wgN/8ajdbsXBhUHm
	 wkJaZ4EpFZ1CA3b3WGvCExG9BJDcz5X7S8pQjU+j126TVDJFrxSbmXQGi0SWVse0F8xYY
	 xH71U48BAbhGxYC7NnIaG5jqivAW00CC8MG3BeWRSfR9iGHJd0doR6QBzV8UW/4dz4g+T
	 U2b08kQqWQ3pShpWTGptykDCArlUGRzJRuw/1zohHqqGzwedIHU3PVj1etTzQ77WaQkPU
	 Bknfgy/YOfiSYCIO2ZyHX6yNsesblvgmQ/IPZoeEGlm3syFYOYVHidehMthEVvEaaIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8xpCgvf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF92606A325;
	Mon, 30 Nov 2026 13:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8xpCgvf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 214C21F00933;
	Mon, 30 Nov 2026 13:13:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044409;
	bh=qigMJwYJwSmzPKROoz1U4IfsxA9zn7vmGbG9BZpv/+I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F8xpCgvf3ljwgHzLrUl55qEMlQhBNTZwTo2DWYq+ba7lYEkbD9DsKDX/GiHnwleXY
	 cFrw00EqxhA0NzcDOlMbXPcmPsv+U3iBdM+E5C+cP0iTD9ND/HotyLbjO0Q9Qf/5lN
	 55ZCFsh2ORkCq0JFS5HclkbSGUC0VwJPcrkEGbeFZqbEAIgPBgNpg3CEapgzs6jWoO
	 sJ44Vx2iRZtM8Iu9iqonw5e8/VkZvYEMfJVzU1oH4pZv3yVcoidM408t2wUtClYim0
	 1lU+0qfpZ63AodeX5KY0UvuGRx10COlVvlNNJ9iqPt/Pom1TzO5gSYN8nFeiYLfdQC
	 LvQrGkO7fsp6g==
From: Geert Uytterhoeven <geert@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
	=?UTF-8?q?Cl=C3=A9ment=20Le=20Goffic?= <clegoffic@baylibre.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>
Cc: devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [PATCH v7 05/14] clk: renesas: r8a78000: Add SCMI remapping support
Date: Mon, 30 Nov 2026 14:12:36 +0100
Message-ID: <59fef401875be3fa436de1e46d51d4a7c93b73c1.1796043912.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796043912.git.geert+renesas@glider.be>
References: <cover.1796043912.git.geert+renesas@glider.be>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Geert Uytterhoeven <geert+renesas@glider.be>

Extend the Clock Pulse Generator driver for R-Car X5H with SCMI support,
to remap DT clock IDs to abstractions (clocks) offered by the SCMI
firmware when running on a system with SCMI, and SCMI support is
enabled.  Take into account some peculiarities of the current SCMI
firmware implementations, and fall-back to fixed-rate clocks as
replacements for SCMI clocks that are not available.
Support for bus clocks used by serial, I2C, and SPI devices is included.

This lets us avoid putting SCMI IDs in DT, and allows us to use the same
hardware description in SoC DTS for systems with and without SCMI
firmware.

Note that fixed-rate clock IDs are now offset to maintain a clear
separation with the SCMI clock ID space, and that the default fallback
map is now populated using a macro, to prevent accidental inclusion of
SCMI firmware clock IDs.

For now, it is assumed SCMI clock IDs are stable, and match SCP FW
SDKv4.31.0 and later.

Suggested-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
v7:
  - No changes,

v6:
  - Add Reviewed-by,
  - Move local variables to loop scope where possible,
  - Add and use MAP_FIXED() macro to populate r8a78000_cpg_default[],
    to prevent accidental inclusion of SCMI firmware clock IDs,
  - Explain use of FIXED_CLK_OFFSET,

v5:
  - Add Tested-by,
  - Rebase,
  - Shrink firmware clock IDs to 16 bits,
  - Add parentheses to FIXED_CLK() macro definition,
  - Extract get_fallback() and simplify fallback code,
  - Rework mapping data structures,
  - Add missing clk_put() after of_clk_get_from_provider() in get_hws(),

v4:
  - Drop unneeded IS_ERR() check after __clk_get_hw(),
  - Mark scmi_clk_np __free(device_node),
  - Assume all SCMI clock IDs are stable, and drop support for handling
    different ID spaces,
  - Include initial mapping table for SCP FW SDKv4.31.0 and later,
  - Try SCMI clocks first, and fall back to the default fixed-frequency
    clocks when not available, as recent firmware versions no longer
    restrict access to some bus clocks,
  - Drop renesas,scmi-firmware support, just find an arm,scmi node
    instead,
  - Fall back to the non-SCMI defaults when SCMI clock support is
    disabled,

v3:
  - Rebase,
  - Consistently use /* sentinel */ for zero sentinels,
  - s/firmware/renesas,scmi-firmware/,
  - Reword,

v2:
  - Spin off from "clk: renesas: Add R-Car X5H CPG SCMI remapping
    driver",
  - Use reverse xmas ordering in r8a78000_cpg_probe(),
  - Propagate error codes from scmi_get_base_info() now it can return
    -EPROBE_DEFER,
  - Improve error message on scmi_get_base_info() failure,
  - Check if SCMI firmware node is available,
  - Replace the scmi_clk_np member of struct r8a78000_cpg_priv by a
    local variable in r8a78000_cpg_probe(), and pass it to
    fill_clk_map(),
  - Join split short lines,
  - Fall back to the default support when SCMI support or firmware is
    not available, or when the detected SCMI firmware version is not
    supported by the driver,
  - Drop mapping tables.
---
 drivers/clk/renesas/r8a78000-cpg.c | 145 ++++++++++++++++++++++++++---
 1 file changed, 133 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/renesas/r8a78000-cpg.c b/drivers/clk/renesas/r8a78000-cpg.c
index b68fd7cd89c994df..314a765fcd6caf4b 100644
--- a/drivers/clk/renesas/r8a78000-cpg.c
+++ b/drivers/clk/renesas/r8a78000-cpg.c
@@ -13,13 +13,14 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/scmi_protocol.h>
 #include <linux/slab.h>
 
 #include <dt-bindings/clock/renesas,r8a78000-cpg.h>
 
 struct clk_id_map_entry {
 	u16 dt_id;		/* DT binding clock ID */
-	u16 fw_id;		/* FIXED_CLK() ID */
+	u16 fw_id;		/* SCMI firmware clock ID or FIXED_CLK() ID */
 };
 
 struct clk_id_map {
@@ -32,6 +33,11 @@ struct clk_id_map {
 	.size = ARRAY_SIZE(_entries),			\
 }
 
+struct cpg_data {
+	const struct clk_id_map *default_map;
+	const struct clk_id_map *fw_map;
+};
+
 enum fixed_clk {
 	FIXED_CLK_66M,
 	FIXED_CLK_133M,
@@ -44,13 +50,14 @@ static const unsigned long fixed_clk_rates[] = {
 	[FIXED_CLK_266M] = 266660000,
 };
 
-#define FIXED_CLK(rate)		FIXED_CLK_ ## rate
+#define FIXED_CLK_OFFSET	0x8000
+#define FIXED_CLK(rate)		(FIXED_CLK_OFFSET + FIXED_CLK_ ## rate)
 
 /**
  * struct r8a78000_cpg_priv - Clock Pulse Generator Private Data
  *
  * @dev: CPG device
- * @map: Mapping from DT clock IDs to fixed-rate clock IDs
+ * @map: Mapping from DT clock IDs to SCMI or fixed-rate clock IDs
  * @hws: Clocks, indexed by @map entry index
  */
 struct r8a78000_cpg_priv {
@@ -89,6 +96,11 @@ static struct clk_hw *r8a78000_clk_get(struct of_phandle_args *spec, void *data)
 	}
 
 	hw = priv->hws[idx];
+	if (!hw) {
+		/* CLOCK_ATTRIBUTES is not supported */
+		dev_err(dev, "Clock %u is not available\n", id);
+		return ERR_PTR(-ENOENT);
+	}
 
 	dev_dbg(dev, "Mapping DT clock %u to %s at %lu Hz\n", id,
 		clk_hw_get_name(hw), clk_hw_get_rate(hw));
@@ -96,6 +108,21 @@ static struct clk_hw *r8a78000_clk_get(struct of_phandle_args *spec, void *data)
 	return hw;
 }
 
+static struct device_node *scmi_find_proto(struct device_node *scmi, u32 proto)
+{
+	for_each_available_child_of_node_scoped(scmi, child) {
+		u32 reg;
+
+		if (of_property_read_u32(child, "reg", &reg))
+			continue;
+
+		if (reg == proto)
+			return_ptr(child);
+	}
+
+	return NULL;
+}
+
 static struct clk_hw **register_fixed_clks(struct device *dev)
 {
 	unsigned int n = ARRAY_SIZE(fixed_clk_rates);
@@ -123,7 +150,20 @@ static struct clk_hw **register_fixed_clks(struct device *dev)
 	return_ptr(hws);
 }
 
-static struct clk_hw **get_hws(struct r8a78000_cpg_priv *priv)
+static struct clk_hw *get_fallback(const struct clk_id_map *map, u16 dt_id,
+				   struct clk_hw **fixed_hws)
+{
+	for (unsigned int i = 0; i < map->size; i++) {
+		if (map->entries[i].dt_id == dt_id)
+			return fixed_hws[map->entries[i].fw_id - FIXED_CLK_OFFSET];
+	}
+
+	return NULL;
+}
+
+static struct clk_hw **get_hws(struct r8a78000_cpg_priv *priv,
+			       const struct clk_id_map *fallback,
+			       struct device_node *scmi_clk_np)
 {
 	const struct clk_id_map *map = priv->map;
 	struct device *dev = priv->dev;
@@ -139,8 +179,39 @@ static struct clk_hw **get_hws(struct r8a78000_cpg_priv *priv)
 
 	for (unsigned int i = 0; i < map->size; i++) {
 		u16 fw_id = map->entries[i].fw_id;
+		struct of_phandle_args scmi_spec;
+		struct clk_hw *hw;
+		struct clk *clk;
+
+		if (fw_id >= FIXED_CLK_OFFSET) {
+			hws[i] = fixed_hws[fw_id - FIXED_CLK_OFFSET];
+			continue;
+		}
+
+		scmi_spec.np = scmi_clk_np;
+		scmi_spec.args_count = 1;
+		scmi_spec.args[0] = fw_id;
+
+		clk = of_clk_get_from_provider(&scmi_spec);
+		if (IS_ERR(clk))
+			return dev_err_cast_probe(dev, clk,
+				"Failed to get SCMI clock %u\n", fw_id);
+
+		hw = __clk_get_hw(clk);
+		clk_put(clk);
+		if (!hw)
+			hw = get_fallback(fallback, map->entries[i].dt_id,
+					  fixed_hws);
+		if (!hw) {
+			/* CLOCK_ATTRIBUTES is not supported */
+			dev_warn(dev, "SCMI clock %u is NULL\n", fw_id);
+			continue;
+		}
+
+		dev_dbg(priv->dev, "SCMI clock %u is %s at %lu Hz\n", fw_id,
+			clk_hw_get_name(hw), clk_hw_get_rate(hw));
 
-		hws[i] = fixed_hws[fw_id];
+		hws[i] = hw;
 	}
 
 	return hws;
@@ -148,22 +219,57 @@ static struct clk_hw **get_hws(struct r8a78000_cpg_priv *priv)
 
 static int r8a78000_cpg_probe(struct platform_device *pdev)
 {
+	struct device_node *scmi_clk_np __free(device_node) = NULL;
+	struct device_node *scmi __free(device_node) = NULL;
 	struct device *dev = &pdev->dev;
+	const struct cpg_data *cpg_data;
 	struct r8a78000_cpg_priv *priv;
 	const struct clk_id_map *map;
 
-	map = of_device_get_match_data(dev);
-	if (!map)
+	cpg_data = of_device_get_match_data(dev);
+	if (!cpg_data)
 		return -ENODEV;
 
+	map = cpg_data->default_map;
+
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv)
 		return -ENOMEM;
 
 	priv->dev = dev;
+
+	if (!IS_ENABLED(CONFIG_COMMON_CLK_SCMI)) {
+		dev_dbg(dev, "SCMI clock support is disabled\n");
+		goto fallback;
+	}
+
+	scmi = of_find_compatible_node(NULL, NULL, "arm,scmi");
+	if (!scmi) {
+		dev_dbg(dev, "Cannot find SCMI firmware node\n");
+		goto fallback;
+	}
+
+	if (!of_device_is_available(scmi)) {
+		dev_dbg(dev, "SCMI firmware node is not available\n");
+		goto fallback;
+	}
+
+	scmi_clk_np = scmi_find_proto(scmi, SCMI_PROTOCOL_CLOCK);
+	if (!scmi_clk_np) {
+		dev_dbg(dev, "Cannot find SCMI clock management protocol\n");
+		goto fallback;
+	}
+
+	map = cpg_data->fw_map;
+
+fallback:
 	priv->map = map;
 
-	priv->hws = get_hws(priv);
+	/*
+	 * We cannot do lazy look-up in r8a78000_clk_get(), as that function is
+	 * called with of_clk_mutex already held.
+	 */
+	priv->hws = get_hws(priv, cpg_data->default_map, scmi_clk_np);
 	if (IS_ERR(priv->hws))
 		return PTR_ERR(priv->hws);
 
@@ -171,15 +277,30 @@ static int r8a78000_cpg_probe(struct platform_device *pdev)
 }
 
 static const struct clk_id_map_entry r8a78000_cpg_default[] = {
-	{ R8A78000_CPG_SGASYNCD4_PERW_BUS,	FIXED_CLK(266M) },
-	{ R8A78000_CPG_SGASYNCD8_PERW_BUS,	FIXED_CLK(133M) },
-	{ R8A78000_CPG_SGASYNCD16_PERW_BUS,	FIXED_CLK(66M) },
+#define MAP_FIXED(id, rate) { id, FIXED_CLK(rate) }
+	MAP_FIXED(R8A78000_CPG_SGASYNCD4_PERW_BUS,	266M),
+	MAP_FIXED(R8A78000_CPG_SGASYNCD8_PERW_BUS,	133M),
+	MAP_FIXED(R8A78000_CPG_SGASYNCD16_PERW_BUS,	66M),
+#undef MAP_FIXED
+};
+
+static const struct clk_id_map_entry r8a78000_cpg_fw[] = {
+	{ R8A78000_CPG_SGASYNCD4_PERW_BUS,	1661 },
+	{ R8A78000_CPG_SGASYNCD8_PERW_BUS,	1662 },
+	{ R8A78000_CPG_SGASYNCD16_PERW_BUS,	1663 },
+	{ R8A78000_CPG_MSO_SCP_MAIN,		1459 },
+	{ R8A78000_CPG_MSOCK_PERW_BUS,		1667 },
+};
+
+static const struct cpg_data r8a78000_cpg_data = {
+	.default_map = CLK_ID_MAP(r8a78000_cpg_default),
+	.fw_map = CLK_ID_MAP(r8a78000_cpg_fw),
 };
 
 static const struct of_device_id r8a78000_cpg_match[] = {
 	{
 		.compatible = "renesas,r8a78000-cpg",
-		.data = CLK_ID_MAP(r8a78000_cpg_default),
+		.data = &r8a78000_cpg_data,
 	},
 	{ /* sentinel */ }
 };
-- 
2.43.0

