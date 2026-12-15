Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370313;
	b=kC2ympfGRQOPX/qO1dzE7v+rvfNWWkjSWkmZMzxur0SIKXAV7Mf1KnPrD3LWx+soJzez
	 J1OaQ9ZZIncx0J/T3Y3g4LdT+lJN85sH6b7iNNKujMgSgDHrLLr6qKjnoY/zs+rfuzx7B
	 OiKeihWao7k0VeOHkmM8tecWfEf3tpL2wpsX+UbpRi2bPLk4J721plDb1CjyY/sJ9D64Y
	 0Xpheqa4G2uFq+k3u7x+vmwQmfhJ1RHPwb7MA9SC7MdZR3wlIWf9dr8+9jepVBIJdtmP/
	 UKpQJNd1/UBTiaD5OT6tzAMQOlXkSTQnfFZJE0EHKiX+FanoDrdfNHKdJhRqmwO8n3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uWlojwmO63JWXMyaL1E2yzWKl/YAhAbMlXmENF5e5UM=;
	b=MnSy6JhCjmE8OTj5rTRPfyUfhXWbrK0znI7QDi/qDstMhhGS98UUqwFnsu/tMv4Xd/ck
	 yps4YhVVOaa002YE+XCRdIfCRhGXfqSH5Bqp2HacGUmT3IsXaJ9/82Rg3VUkfbBFe/Xub
	 Kkg/pZxpvM0K9dWXXA03nny4ueTXu1UBnntrRXcSr7+wV574F2ximFc/Owwyfk0rpWi7L
	 QlMtKiseSuytBBGF7STjjpG9QXfEqaClvOCBBY+DiqzbUymDyIYOg9IAJJraL8Ouuwbjc
	 aV0wdfywizPKIkc8pomJhzWT0O3daPb5pwIdtFMptOGxzgnHxaD8Kma/0Trje8DsUHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7V+OYWr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8E3606A31D;
	Tue, 15 Dec 2026 21:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7V+OYWr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1901D1F00936;
	Tue, 15 Dec 2026 21:31:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797370313;
	bh=uWlojwmO63JWXMyaL1E2yzWKl/YAhAbMlXmENF5e5UM=;
	h=From:To:Cc:Subject:Date;
	b=X7V+OYWrtaLqq0O2xzRymh5UcUMirTLMW0Y8LO52hy0TabJAS/e6gcTrw4Qfokzvv
	 meCy+yTVk4S/cgzbuxR9l+fwtbjU5pVvbmZCTQdxFsGiFsCFn+fNYWSltxyX6iArh6
	 PytCgU7+kvrDSsco7C67+Gj+P5TqW6o9s+Sx0QtrPq+wXJkYGZF6LPXBDWeF8luJvJ
	 LgWyrLx8vfySv0YaqtuwC8/0bxJEcSz4/Mtw/P1M6GFOIAxjzZ5MuAKG+LOCT5MJzh
	 X7LNMCIxWehTklNUDx1frWJhhTf/phj9Ok81K8+QskXRv+Ve7CJfZoZ3zmhi/ISAKV
	 epxxaL+yM2IeQ==
From: Geert Uytterhoeven <geert@kernel.org>
To: Ulf Hansson <ulfh@kernel.org>,
	David Lechner <david@lechnology.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Nishanth Menon <nm@ti.com>,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Dong Aisheng <aisheng.dong@nxp.com>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
Cc: linux-pm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [PATCH treewide v2] pmdomain: Pass genpdspec to .attach_dev() callback
Date: Tue, 15 Dec 2026 22:31:41 +0100
Message-ID: <6087d7ec492688f796a8797f51bf6958d188a9a3.1797369734.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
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

R-Car X5H Module Controller (MDLC) power domain specifiers contain both
domain/provider-specific and module/consumer-specific parts.  The latter
cause issues when a device is part of multiple power domains:
  - The genpd_xlate_t callback to look up a PM Domain is passed an
    of_phandle_args structure, so the translation function has access to
    the full power domain specifier.
  - The optional callback to attach a device to a PM Domain is passed
    only the domain and device, so it has no direct access to the power
    domain specifier.
    r8a78000_mdlc_attach_dev() works around this by parsing the
    "power-domains" property of the device, but that works only when it
    contains a single item.  When the property contains multiple items,
    there is no reliable way to find out the relevant one.

Fix this by passing the full power domain specifier to the
generic_pm_domain.attach_dev() callback, too, and to the intermediate
genpd_add_device() function.  Adjust its lifetime in
__genpd_dev_pm_attach() accordingly.

Update all .attach() callbacks to take the new parameter.
Simplify omap_prm_domain_attach_dev() and r8a78000_mdlc_attach_dev() by
using the passed genpdspec instead of reparsing "power-domains".

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
---
v2:
  - Update zynqmp_gpd_power_off() kerneldoc,
  - Rebase on top of commit 672021266a14e1a9 ("pmdomain: renesas:
    r8a78000: Add SCMI remapping support") in pmdomain/next.

This also seems to match the problem description in the comments at the
top of drivers/pmdomain/imx/scu-pd.c, mentioning both the need for
device-specific "resource ids" and supporting multiple domains.

Tested on R-Car X5H Ironhide and BeagleBone Black.
Changes to other drivers were compile-tested.
---
 drivers/clk/davinci/psc.c                    |  3 ++-
 drivers/clk/renesas/clk-mstp.c               |  3 ++-
 drivers/clk/renesas/r9a06g032-clocks.c       |  3 ++-
 drivers/clk/renesas/renesas-cpg-mssr.c       |  3 ++-
 drivers/clk/renesas/rzg2l-cpg.c              |  4 +++-
 drivers/clk/renesas/rzv2h-cpg.c              |  4 +++-
 drivers/pmdomain/arm/scmi_perf_domain.c      |  3 ++-
 drivers/pmdomain/core.c                      | 14 +++++++-----
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c |  3 ++-
 drivers/pmdomain/qcom/cpr.c                  |  3 ++-
 drivers/pmdomain/renesas/r8a78000-mdlc.c     | 22 ++++++++----------
 drivers/pmdomain/rockchip/pm-domains.c       |  3 ++-
 drivers/pmdomain/ti/omap_prm.c               | 24 +++++++-------------
 drivers/pmdomain/xilinx/zynqmp-pm-domains.c  |  4 +++-
 include/linux/clk/renesas.h                  |  7 ++++--
 include/linux/pm_domain.h                    |  3 ++-
 16 files changed, 57 insertions(+), 49 deletions(-)

diff --git a/drivers/clk/davinci/psc.c b/drivers/clk/davinci/psc.c
index 73dce7ce2be6cc88..58fc22e69c633c06 100644
--- a/drivers/clk/davinci/psc.c
+++ b/drivers/clk/davinci/psc.c
@@ -174,7 +174,8 @@ static const struct clk_ops davinci_lpsc_clk_ops = {
 };
 
 static int davinci_psc_genpd_attach_dev(struct generic_pm_domain *pm_domain,
-					struct device *dev)
+					struct device *dev,
+					const struct of_phandle_args *genpdspec)
 {
 	struct davinci_lpsc_clk *lpsc = to_davinci_lpsc_clk(pm_domain);
 	struct clk *clk;
diff --git a/drivers/clk/renesas/clk-mstp.c b/drivers/clk/renesas/clk-mstp.c
index 0ab3b290aa631111..3a27c57a9efe5aec 100644
--- a/drivers/clk/renesas/clk-mstp.c
+++ b/drivers/clk/renesas/clk-mstp.c
@@ -249,7 +249,8 @@ static void __init cpg_mstp_clocks_init(struct device_node *np)
 }
 CLK_OF_DECLARE(cpg_mstp_clks, "renesas,cpg-mstp-clocks", cpg_mstp_clocks_init);
 
-int cpg_mstp_attach_dev(struct generic_pm_domain *unused, struct device *dev)
+int cpg_mstp_attach_dev(struct generic_pm_domain *unused, struct device *dev,
+			const struct of_phandle_args *genpdspec)
 {
 	struct device_node *np = dev->of_node;
 	struct of_phandle_args clkspec;
diff --git a/drivers/clk/renesas/r9a06g032-clocks.c b/drivers/clk/renesas/r9a06g032-clocks.c
index 77c6ac903bbfb8c2..1a130fa874cc4554 100644
--- a/drivers/clk/renesas/r9a06g032-clocks.c
+++ b/drivers/clk/renesas/r9a06g032-clocks.c
@@ -768,7 +768,8 @@ static int create_add_module_clock(struct of_phandle_args *clkspec,
 }
 
 static int r9a06g032_attach_dev(struct generic_pm_domain *pd,
-				struct device *dev)
+				struct device *dev,
+				const struct of_phandle_args *genpdspec)
 {
 	struct device_node *np = dev->of_node;
 	struct of_phandle_args clkspec;
diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renesas/renesas-cpg-mssr.c
index 42236917a830ecce..847e2b586f57aa21 100644
--- a/drivers/clk/renesas/renesas-cpg-mssr.c
+++ b/drivers/clk/renesas/renesas-cpg-mssr.c
@@ -615,7 +615,8 @@ static bool cpg_mssr_is_pm_clk(const struct of_phandle_args *clkspec,
 	}
 }
 
-int cpg_mssr_attach_dev(struct generic_pm_domain *unused, struct device *dev)
+int cpg_mssr_attach_dev(struct generic_pm_domain *unused, struct device *dev,
+			const struct of_phandle_args *genpdspec)
 {
 	struct cpg_mssr_clk_domain *pd = cpg_mssr_clk_domain;
 	struct device_node *np = dev->of_node;
diff --git a/drivers/clk/renesas/rzg2l-cpg.c b/drivers/clk/renesas/rzg2l-cpg.c
index a69e5433d0c74fd8..7b7f96e127a75b00 100644
--- a/drivers/clk/renesas/rzg2l-cpg.c
+++ b/drivers/clk/renesas/rzg2l-cpg.c
@@ -2533,7 +2533,9 @@ static bool rzg2l_cpg_is_pm_clk(struct rzg2l_cpg_priv *priv,
 	}
 }
 
-static int rzg2l_cpg_attach_dev(struct generic_pm_domain *domain, struct device *dev)
+static int rzg2l_cpg_attach_dev(struct generic_pm_domain *domain,
+				struct device *dev,
+				const struct of_phandle_args *genpdspec)
 {
 	struct rzg2l_cpg_priv *priv = container_of(domain, struct rzg2l_cpg_priv, genpd);
 	struct device_node *np = dev->of_node;
diff --git a/drivers/clk/renesas/rzv2h-cpg.c b/drivers/clk/renesas/rzv2h-cpg.c
index 589c4d56ded06de2..c9067341279bad4a 100644
--- a/drivers/clk/renesas/rzv2h-cpg.c
+++ b/drivers/clk/renesas/rzv2h-cpg.c
@@ -1459,7 +1459,9 @@ static bool rzv2h_cpg_is_pm_clk(struct rzv2h_cpg_pd *pd,
 	}
 }
 
-static int rzv2h_cpg_attach_dev(struct generic_pm_domain *domain, struct device *dev)
+static int rzv2h_cpg_attach_dev(struct generic_pm_domain *domain,
+				struct device *dev,
+				const struct of_phandle_args *genpdspec)
 {
 	struct rzv2h_cpg_pd *pd = container_of(domain, struct rzv2h_cpg_pd, genpd);
 	struct device_node *np = dev->of_node;
diff --git a/drivers/pmdomain/arm/scmi_perf_domain.c b/drivers/pmdomain/arm/scmi_perf_domain.c
index b1d20fecaf3e43fa..fcd9b896bb0c0f44 100644
--- a/drivers/pmdomain/arm/scmi_perf_domain.c
+++ b/drivers/pmdomain/arm/scmi_perf_domain.c
@@ -44,7 +44,8 @@ scmi_pd_set_perf_state(struct generic_pm_domain *genpd, unsigned int state)
 }
 
 static int
-scmi_pd_attach_dev(struct generic_pm_domain *genpd, struct device *dev)
+scmi_pd_attach_dev(struct generic_pm_domain *genpd, struct device *dev,
+		   const struct of_phandle_args *genpdspec)
 {
 	struct scmi_perf_domain *pd = to_scmi_pd(genpd);
 	int ret;
diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index 467d6e6e34dc21f8..9c362b4faa430fe3 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -2046,7 +2046,8 @@ static int genpd_get_cpu(struct generic_pm_domain *genpd, struct device *dev)
 }
 
 static int genpd_add_device(struct generic_pm_domain *genpd, struct device *dev,
-			    struct device *base_dev)
+			    struct device *base_dev,
+			    const struct of_phandle_args *genpdspec)
 {
 	struct genpd_governor_data *gd = genpd->gd;
 	struct generic_pm_domain_data *gpd_data;
@@ -2062,7 +2063,7 @@ static int genpd_add_device(struct generic_pm_domain *genpd, struct device *dev,
 
 	gpd_data->hw_mode = genpd->get_hwmode_dev ? genpd->get_hwmode_dev(genpd, dev) : false;
 
-	ret = genpd->attach_dev ? genpd->attach_dev(genpd, dev) : 0;
+	ret = genpd->attach_dev ? genpd->attach_dev(genpd, dev, genpdspec) : 0;
 	if (ret)
 		goto out;
 
@@ -2101,7 +2102,7 @@ int pm_genpd_add_device(struct generic_pm_domain *genpd, struct device *dev)
 		return -EINVAL;
 
 	mutex_lock(&gpd_list_lock);
-	ret = genpd_add_device(genpd, dev, dev);
+	ret = genpd_add_device(genpd, dev, dev, NULL);
 	mutex_unlock(&gpd_list_lock);
 
 	return ret;
@@ -3249,7 +3250,7 @@ int of_genpd_add_device(const struct of_phandle_args *genpdspec, struct device *
 		goto out;
 	}
 
-	ret = genpd_add_device(genpd, dev, dev);
+	ret = genpd_add_device(genpd, dev, dev, genpdspec);
 
 out:
 	mutex_unlock(&gpd_list_lock);
@@ -3508,8 +3509,8 @@ static int __genpd_dev_pm_attach(struct device *dev, struct device *base_dev,
 
 	mutex_lock(&gpd_list_lock);
 	pd = of_genpd_get_from_provider(&pd_args);
-	of_node_put(pd_args.np);
 	if (IS_ERR(pd)) {
+		of_node_put(pd_args.np);
 		mutex_unlock(&gpd_list_lock);
 		dev_dbg(dev, "%s() failed to find PM domain: %ld\n",
 			__func__, PTR_ERR(pd));
@@ -3518,7 +3519,8 @@ static int __genpd_dev_pm_attach(struct device *dev, struct device *base_dev,
 
 	dev_dbg(dev, "adding to PM domain %s\n", pd->name);
 
-	ret = genpd_add_device(pd, dev, base_dev);
+	ret = genpd_add_device(pd, dev, base_dev, &pd_args);
+	of_node_put(pd_args.np);
 	mutex_unlock(&gpd_list_lock);
 
 	if (ret < 0)
diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
index a52e71b3912afe00..d2c9a95564d6dcea 100644
--- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
+++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
@@ -636,7 +636,8 @@ static void mtk_mfg_mbox_rx_callback(struct mbox_client *cl, void *mssg)
 	complete(&mb->rx_done);
 }
 
-static int mtk_mfg_attach_dev(struct generic_pm_domain *pd, struct device *dev)
+static int mtk_mfg_attach_dev(struct generic_pm_domain *pd, struct device *dev,
+			      const struct of_phandle_args *genpdspec)
 {
 	struct mtk_mfg *mfg = mtk_mfg_from_genpd(pd);
 	struct dev_pm_opp_data *so = mfg->stack_opps;
diff --git a/drivers/pmdomain/qcom/cpr.c b/drivers/pmdomain/qcom/cpr.c
index 4e86ffc85a5b390d..cf0d5bcde7c84f78 100644
--- a/drivers/pmdomain/qcom/cpr.c
+++ b/drivers/pmdomain/qcom/cpr.c
@@ -1428,7 +1428,8 @@ static int cpr_power_on(struct generic_pm_domain *domain)
 }
 
 static int cpr_pd_attach_dev(struct generic_pm_domain *domain,
-			     struct device *dev)
+			     struct device *dev,
+			     const struct of_phandle_args *genpdspec)
 {
 	struct cpr_drv *drv = container_of(domain, struct cpr_drv, pd);
 	const struct acc_desc *acc_desc = drv->acc_desc;
diff --git a/drivers/pmdomain/renesas/r8a78000-mdlc.c b/drivers/pmdomain/renesas/r8a78000-mdlc.c
index e32d44bf2526da4b..424d3f401582eed2 100644
--- a/drivers/pmdomain/renesas/r8a78000-mdlc.c
+++ b/drivers/pmdomain/renesas/r8a78000-mdlc.c
@@ -242,38 +242,34 @@ static struct clk *scmi_get_clk(struct device *dev, struct device_node *np,
 }
 
 static int r8a78000_mdlc_attach_dev(struct generic_pm_domain *domain,
-				    struct device *dev)
+				    struct device *dev,
+				    const struct of_phandle_args *genpdspec)
 {
-	struct device_node *np = dev->of_node;
 	const struct mod_id_map_entry *entry;
 	struct r8a78000_mdlc_priv *priv;
-	struct of_phandle_args pd_spec;
 	struct clk *clk, *parent;
 	int ret, idx;
 	u32 id;
 
-	ret = of_parse_phandle_with_args(np, "power-domains",
-					 "#power-domain-cells", 0, &pd_spec);
-	if (ret < 0)
-		return ret;
+	if (!genpdspec) {
+		dev_warn(dev, "No genpdspec for domain %s\n", domain->name);
+		return 0;
+	}
 
 	scoped_guard(mutex, &r8a78000_mdlc_lock) {
 		hlist_for_each_entry(priv, &r8a78000_mdlc_list, link) {
-			if (priv->np == pd_spec.np)
+			if (priv->np == genpdspec->np)
 				break;
 		}
 	}
 
 	if (!priv) {
 		dev_warn(dev, "%s: Ignoring non-MDLC %pOF\n", __func__,
-			 pd_spec.np);
-		of_node_put(pd_spec.np);
+			 genpdspec->np);
 		return 0;
 	}
 
-	id = pd_spec.args[1];
-	of_node_put(pd_spec.np);
-
+	id = genpdspec->args[1];
 	idx = mod_id_map_find(priv->mod_map, id);
 	if (idx < 0) {
 		dev_err(dev, "Unknown module 0x%x\n", id);
diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index e56651de84a3f767..44ad85baba05c6b9 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -781,7 +781,8 @@ static int rockchip_pd_power_off(struct generic_pm_domain *domain)
 }
 
 static int rockchip_pd_attach_dev(struct generic_pm_domain *genpd,
-				  struct device *dev)
+				  struct device *dev,
+				  const struct of_phandle_args *genpdspec)
 {
 	struct clk *clk;
 	int i;
diff --git a/drivers/pmdomain/ti/omap_prm.c b/drivers/pmdomain/ti/omap_prm.c
index eb4ce7cf9c176936..ca329525af5f701c 100644
--- a/drivers/pmdomain/ti/omap_prm.c
+++ b/drivers/pmdomain/ti/omap_prm.c
@@ -633,25 +633,17 @@ static int omap_prm_domain_attach_clock(struct device *dev,
 }
 
 static int omap_prm_domain_attach_dev(struct generic_pm_domain *domain,
-				      struct device *dev)
+				      struct device *dev,
+				      const struct of_phandle_args *genpdspec)
 {
-	struct of_phandle_args pd_args;
-	struct omap_prm_domain *prmd;
-	struct device_node *np;
+	struct omap_prm_domain *prmd = genpd_to_prm_domain(domain);
 	int ret;
 
-	prmd = genpd_to_prm_domain(domain);
-	np = dev->of_node;
-
-	ret = of_parse_phandle_with_args(np, "power-domains",
-					 "#power-domain-cells", 0, &pd_args);
-	if (ret < 0)
-		return ret;
-
-	if (pd_args.args_count != 0)
-		dev_warn(dev, "%s: unusupported #power-domain-cells: %i\n",
-			 prmd->pd.name, pd_args.args_count);
-	of_node_put(pd_args.np);
+	if (!genpdspec)
+		dev_warn(dev, "%s: no genpdspec\n", prmd->pd.name);
+	else if (genpdspec->args_count != 0)
+		dev_warn(dev, "%s: unsupported #power-domain-cells: %i\n",
+			 prmd->pd.name, genpdspec->args_count);
 
 	ret = omap_prm_domain_attach_clock(dev, prmd);
 	if (ret)
diff --git a/drivers/pmdomain/xilinx/zynqmp-pm-domains.c b/drivers/pmdomain/xilinx/zynqmp-pm-domains.c
index 892c0709334094a9..fad22f775ef3fa38 100644
--- a/drivers/pmdomain/xilinx/zynqmp-pm-domains.c
+++ b/drivers/pmdomain/xilinx/zynqmp-pm-domains.c
@@ -146,11 +146,13 @@ static int zynqmp_gpd_power_off(struct generic_pm_domain *domain)
  * zynqmp_gpd_attach_dev() - Attach device to the PM domain
  * @domain:	Generic PM domain
  * @dev:	Device to attach
+ * @genpdspec:	Power domain specifier used for looking up the PM domain
  *
  * Return: 0 on success, error code otherwise
  */
 static int zynqmp_gpd_attach_dev(struct generic_pm_domain *domain,
-				 struct device *dev)
+				 struct device *dev,
+				 const struct of_phandle_args *genpdspec)
 {
 	struct zynqmp_pm_domain *pd = to_zynqmp_pm_domain(domain);
 	int ret;
diff --git a/include/linux/clk/renesas.h b/include/linux/clk/renesas.h
index c9495558cd5c0b3e..e4f805c77b2fb154 100644
--- a/include/linux/clk/renesas.h
+++ b/include/linux/clk/renesas.h
@@ -17,10 +17,12 @@
 struct device;
 struct device_node;
 struct generic_pm_domain;
+struct of_phandle_args;
 
 void cpg_mstp_add_clk_domain(struct device_node *np);
 #ifdef CONFIG_CLK_RENESAS_CPG_MSTP
-int cpg_mstp_attach_dev(struct generic_pm_domain *unused, struct device *dev);
+int cpg_mstp_attach_dev(struct generic_pm_domain *unused, struct device *dev,
+			const struct of_phandle_args *genpdspec);
 void cpg_mstp_detach_dev(struct generic_pm_domain *unused, struct device *dev);
 #else
 #define cpg_mstp_attach_dev	NULL
@@ -28,7 +30,8 @@ void cpg_mstp_detach_dev(struct generic_pm_domain *unused, struct device *dev);
 #endif
 
 #ifdef CONFIG_CLK_RENESAS_CPG_MSSR
-int cpg_mssr_attach_dev(struct generic_pm_domain *unused, struct device *dev);
+int cpg_mssr_attach_dev(struct generic_pm_domain *unused, struct device *dev,
+			const struct of_phandle_args *genpdspec);
 void cpg_mssr_detach_dev(struct generic_pm_domain *unused, struct device *dev);
 #else
 #define cpg_mssr_attach_dev	NULL
diff --git a/include/linux/pm_domain.h b/include/linux/pm_domain.h
index 0f2a9bf48c3e388d..a58550490781370e 100644
--- a/include/linux/pm_domain.h
+++ b/include/linux/pm_domain.h
@@ -237,7 +237,8 @@ struct generic_pm_domain {
 	bool (*get_hwmode_dev)(struct generic_pm_domain *domain,
 			      struct device *dev);
 	int (*attach_dev)(struct generic_pm_domain *domain,
-			  struct device *dev);
+			  struct device *dev,
+			  const struct of_phandle_args *genpdspec);
 	void (*detach_dev)(struct generic_pm_domain *domain,
 			   struct device *dev);
 	unsigned int flags;		/* Bit field of configs for genpd */
-- 
2.43.0

