Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156271;
	b=AuoYJiKbF2u0ghft4N5t7GRDy4XRVaxZbcyI6kEO4vyW+Mzrvmo+UAI1FDJkjKKayTQ+
	 AjVo1skqS/35iNbdUJllDz210RTbwAx/WljqUKiwiMfkTY6VWSeeyW76JGbs5cmdF10kD
	 /Unib9O5TVUc9xyoChm6uVKAfF5LNjm4Wd2ojYQxpPK36VGO9cI7V99Fg0x5O9y6kGomt
	 xIkXoIco65fk7es14xLzQ8ux1aC8HC31P0o4g4+5HnfwJNqWSV/HNxcodZEyi0NZf/G9f
	 1bWiygqvNBR/CU0jgE9JN18XbduC6eDZWiQYSZKmxOX58jpSA6MZyS8lbHrCnS2YZwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156271;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cCUwxkC02Ed4kN0cm/sNMB6B6wdTpWLWk8/XjorOvDQ=;
	b=o4sgke0Rp1rgCl5OLujHGMKYsA3ejejh/RGTn6N7CQ6O42KEc6le7LoVG/+GaeGyuvc+
	 +SG++dAmWqI1H6G8ZCIoPLgU0H225qVdkbSB7V0Yhnk1/0GLhBaHdmQNVQiGxovyMmReb
	 GqY7LZhJ056Z/DTvYcTtv6+IhyTWHwzS9Y3SsUrmk4PIkxQwTk1YD2O+VEZQtqwmWBe9y
	 nQ8AFQhaudKXwKipjQ1hH0rRiLabID3L/oI2QM/Q9JiFpZcsYfQSG8wtwplhVq+pXhXQ2
	 RSjgYeYKSFlePBvUo4ZC+HeQeh7aWi3CCehOx7gTFw9Pu0t1ktfYCby/gEmztjbkRLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF0A60A2608
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 10:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF0A60A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so1573665e9.3
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 02:04:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156270; x=1797761070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cCUwxkC02Ed4kN0cm/sNMB6B6wdTpWLWk8/XjorOvDQ=;
        b=hdm9L0Tf1TGbY07jxyOxfkDuGM5tmpz5Flb8NI6BhJsm8nvEqmRR41IC2eddzll0Ae
         VkBmbOcXP95be9VBoFkuslCaA+stUckX7g5Bq0Gq40Tw0UwlLZ/wlMnU9RqToGkHgbZb
         1q9Qn0vnWfosLRgo6xOHpWB/+0Z4Cwa9ebbyjKElpXTWO7Jr57imVl+9KDxq8UksubYR
         2ahzR3B+s+OpbsOfk7y+a2/E8y4OdnEwbTJLOVM00BNILlr4/aE53HRzDpLZ+brH65vq
         6VacqTZwb6pbpM1wVSXNJnxcQ4vFkNsotVH0uhaNHB6bDlDJxGh1VGG8H3uc5w1LQayu
         ZLPw==
X-Forwarded-Encrypted: i=1; AL+hErEBJpJrXy1ibFw6boEi48ZPe6DMy/4se8gOdn94gn98aKvb2jpfllAFha96qV51OaZ++DBm+yQcew==@vger.kernel.org
X-Gm-Message-State: APuU4Z+bjGFWdTFSzPBecVip0689nPK/OeRExr1Z7TAXFKFDyryoTh0p
	vJ4xHmQiqQ9mjRt/p2n0P9uufrB/vYErMHbsy9KGJZG59TmqdfF62C9k
X-Gm-Gg: AZFdTZd6ZZsna6ZmUIr0jt9KBTUqgTbMMgp3tDvMwv6QXEPliDigzy6i893rsDBtEOo
	snwHoN54ekb2W9dFUPlU2PeDi+r58S1ZqAHTkxjbvJwz+QEMKTEDNZ1AWE/l8T1GjR63cT6mOYw
	6sHQYmwlwGL5KRFN4NgHa4/iOljhC9syUsGkBMsQ2IHbRYv6JKeLODMbdOl6rpybeTwpO5iSBNe
	HHJ5Ut2M4i1GBfodth+eGMS3RGU863lhQIXRvE7h8Z1o6AYnzkyYrhpA95zJSg/6gEu6VCBAD9/
	vfln8SbJZaLFRJhkhKtKi9Ivf0TetqpnmPPwGSHOKDeyMHVxECwYZB9beXotgxX66JJ7EwlQLn2
	ocFX1ZG3h4IhYfxRRoLvbjkKQ9zpL05mRJEv/5j/ugUEHZN1958hev12zw3Y3QNsaOcIvESU9t/
	uP6LrUE4nIsttgJUbBeeq6zpVIH/GHD9km7BW2Pvv0ZXH0KaVKXDJyP3C2r3sMKfRsionXYB8rk
	s7Ws5E6mMq8uFRUFAkef0bZj1p+SQnTRgEhJjkODhHQAxsg6JiGgow6gHqRP1YZxaX3rQf8V8uY
	53r6RDHqRAt5M9HC0I11H6A0ltHTSccCdc8tY3yjEnyQsUcZDncpAv4tr41Q+Y0CN4Cj5t+QVFf
	ot+xQebNS05srpZi4/9Sfyf8O
X-Received: by 2002:a05:600c:3508:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bc34d23d5cmr68279695e9.15.1797156269768;
        Sun, 13 Dec 2026 02:04:29 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:29 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 04/22] pmdomain: amlogic: t7: power the HDMI transmitter memories with their domain
Date: Sun, 13 Dec 2026 10:04:03 +0000
Message-ID: <20261213100421.907799-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

The secure firmware switches the T7 VPU and HDMI power domain, but it
leaves the memory power-down bits of the HDMI transmitter set. With the
bits set, the transmitter memories stay off, and the HDMI output cannot
work even with the domain on.

Clear the bits after the domain is on, and set them again before it goes
off, when the device tree gives the power controller.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/pmdomain/amlogic/Kconfig             |  1 +
 drivers/pmdomain/amlogic/meson-secure-pwrc.c | 72 ++++++++++++++++++--
 2 files changed, 68 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/amlogic/Kconfig b/drivers/pmdomain/amlogic/Kconfig
index e72b664174af..a5a13d2721cf 100644
--- a/drivers/pmdomain/amlogic/Kconfig
+++ b/drivers/pmdomain/amlogic/Kconfig
@@ -19,6 +19,7 @@ config MESON_SECURE_PM_DOMAINS
 	depends on HAVE_ARM_SMCCC
 	default ARCH_MESON
 	select PM_GENERIC_DOMAINS
+	select MFD_SYSCON
 	select PM_GENERIC_DOMAINS_OF
 	help
 	  Support for the power controller on Amlogic A1/C1 series.
diff --git a/drivers/pmdomain/amlogic/meson-secure-pwrc.c b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
index 53e3fa10328e..e26c6e64235b 100644
--- a/drivers/pmdomain/amlogic/meson-secure-pwrc.c
+++ b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
@@ -6,10 +6,13 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/bits.h>
 #include <linux/io.h>
+#include <linux/mfd/syscon.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
+#include <linux/regmap.h>
 #include <dt-bindings/power/meson-a1-power.h>
 #include <dt-bindings/power/amlogic,c3-pwrc.h>
 #include <dt-bindings/power/meson-s4-power.h>
@@ -28,10 +31,16 @@
 #define PWRC_OFF	0
 #define PWRC_NO_PARENT	UINT_MAX
 
+struct meson_secure_pwrc_mem_pd {
+	unsigned int reg;
+	unsigned int mask;
+};
+
 struct meson_secure_pwrc_domain {
 	struct generic_pm_domain base;
 	unsigned int index;
 	unsigned int parent;
+	const struct meson_secure_pwrc_mem_pd *mem_pd;
 	struct meson_secure_pwrc *pwrc;
 };
 
@@ -39,6 +48,7 @@ struct meson_secure_pwrc {
 	struct meson_secure_pwrc_domain *domains;
 	struct genpd_onecell_data xlate;
 	struct meson_sm_firmware *fw;
+	struct regmap *pwrctrl;
 };
 
 struct meson_secure_pwrc_domain_desc {
@@ -47,6 +57,7 @@ struct meson_secure_pwrc_domain_desc {
 	unsigned int flags;
 	char *name;
 	bool (*is_off)(struct meson_secure_pwrc_domain *pwrc_domain);
+	const struct meson_secure_pwrc_mem_pd *mem_pd;
 };
 
 struct meson_secure_pwrc_domain_data {
@@ -65,15 +76,32 @@ static bool pwrc_secure_is_off(struct meson_secure_pwrc_domain *pwrc_domain)
 	return is_off;
 }
 
+/* Power the memories of a domain up or down, if it has any. */
+static int meson_secure_pwrc_mem_power(struct meson_secure_pwrc_domain *pwrc_domain,
+				       bool on)
+{
+	const struct meson_secure_pwrc_mem_pd *mem_pd = pwrc_domain->mem_pd;
+	struct regmap *pwrctrl = pwrc_domain->pwrc->pwrctrl;
+
+	if (!mem_pd || !pwrctrl)
+		return 0;
+
+	return regmap_update_bits(pwrctrl, mem_pd->reg, mem_pd->mask, on ? 0 : mem_pd->mask);
+}
+
 static int meson_secure_pwrc_off(struct generic_pm_domain *domain)
 {
 	int ret = 0;
 	struct meson_secure_pwrc_domain *pwrc_domain =
 		container_of(domain, struct meson_secure_pwrc_domain, base);
 
+	meson_secure_pwrc_mem_power(pwrc_domain, false);
+
 	if (meson_sm_call(pwrc_domain->pwrc->fw, SM_A1_PWRC_SET, NULL,
 			  pwrc_domain->index, PWRC_OFF, 0, 0, 0) < 0) {
 		pr_err("failed to set power domain off\n");
+		/* The domain stays on, so must its memories. */
+		meson_secure_pwrc_mem_power(pwrc_domain, true);
 		ret = -EINVAL;
 	}
 
@@ -82,17 +110,16 @@ static int meson_secure_pwrc_off(struct generic_pm_domain *domain)
 
 static int meson_secure_pwrc_on(struct generic_pm_domain *domain)
 {
-	int ret = 0;
 	struct meson_secure_pwrc_domain *pwrc_domain =
 		container_of(domain, struct meson_secure_pwrc_domain, base);
 
 	if (meson_sm_call(pwrc_domain->pwrc->fw, SM_A1_PWRC_SET, NULL,
 			  pwrc_domain->index, PWRC_ON, 0, 0, 0) < 0) {
 		pr_err("failed to set power domain on\n");
-		ret = -EINVAL;
+		return -EINVAL;
 	}
 
-	return ret;
+	return meson_secure_pwrc_mem_power(pwrc_domain, true);
 }
 
 #define SEC_PD(__name, __flag)			\
@@ -329,6 +356,24 @@ static const struct meson_secure_pwrc_domain_desc s7d_pwrc_domains[] = {
 	SEC_PD(S7D_DDR,		GENPD_FLAG_ALWAYS_ON),
 };
 
+#define SEC_PD_MEM(__name, __flag, __mem_pd)	\
+[PWRC_##__name##_ID] =				\
+{						\
+	.name = #__name,			\
+	.index = PWRC_##__name##_ID,		\
+	.is_off = pwrc_secure_is_off,		\
+	.flags = __flag,			\
+	.parent = PWRC_NO_PARENT,		\
+	.mem_pd = __mem_pd,			\
+}
+
+#define T7_PWRCTRL_MEM_PD11		0x6c
+
+static const struct meson_secure_pwrc_mem_pd t7_vpu_hdmi_mem_pd = {
+	.reg = T7_PWRCTRL_MEM_PD11,
+	.mask = GENMASK(15, 8),
+};
+
 static const struct meson_secure_pwrc_domain_desc t7_pwrc_domains[] = {
 	SEC_PD(T7_DSPA,		0),
 	SEC_PD(T7_DSPB,		0),
@@ -336,7 +381,7 @@ static const struct meson_secure_pwrc_domain_desc t7_pwrc_domains[] = {
 	TOP_PD(T7_DOS_HEVC,	0, PWRC_T7_NIC3_ID),
 	TOP_PD(T7_DOS_VDEC,	0, PWRC_T7_NIC3_ID),
 	TOP_PD(T7_DOS_WAVE,	0, PWRC_T7_NIC3_ID),
-	SEC_PD(T7_VPU_HDMI,	0),
+	SEC_PD_MEM(T7_VPU_HDMI,	0, &t7_vpu_hdmi_mem_pd),
 	SEC_PD(T7_USB_COMB,	0),
 	SEC_PD(T7_PCIE,		0),
 	TOP_PD(T7_GE2D,		0, PWRC_T7_NIC3_ID),
@@ -450,11 +495,18 @@ static int meson_secure_pwrc_probe(struct platform_device *pdev)
 	if (!pwrc->domains)
 		return -ENOMEM;
 
+	pwrc->pwrctrl = syscon_regmap_lookup_by_phandle_optional(pdev->dev.of_node,
+								 "amlogic,pwrctrl");
+	if (IS_ERR(pwrc->pwrctrl))
+		return dev_err_probe(&pdev->dev, PTR_ERR(pwrc->pwrctrl),
+				     "failed to get the power controller\n");
+
 	pwrc->xlate.num_domains = match->count;
 	platform_set_drvdata(pdev, pwrc);
 
 	for (i = 0 ; i < match->count ; ++i) {
 		struct meson_secure_pwrc_domain *dom = &pwrc->domains[i];
+		bool is_off;
 
 		if (!match->domains[i].name)
 			continue;
@@ -462,6 +514,7 @@ static int meson_secure_pwrc_probe(struct platform_device *pdev)
 		dom->pwrc = pwrc;
 		dom->index = match->domains[i].index;
 		dom->parent = match->domains[i].parent;
+		dom->mem_pd = match->domains[i].mem_pd;
 		dom->base.name = match->domains[i].name;
 		dom->base.flags = match->domains[i].flags;
 		dom->base.power_on = meson_secure_pwrc_on;
@@ -470,7 +523,16 @@ static int meson_secure_pwrc_probe(struct platform_device *pdev)
 		if (match->domains[i].is_off(dom) && (dom->base.flags & GENPD_FLAG_ALWAYS_ON))
 			meson_secure_pwrc_on(&dom->base);
 
-		ret = pm_genpd_init(&dom->base, NULL, match->domains[i].is_off(dom));
+		is_off = match->domains[i].is_off(dom);
+		/*
+		 * The bootloader can leave a domain on with its memories
+		 * powered down, and genpd does not power on a domain that is
+		 * already on.
+		 */
+		if (!is_off)
+			meson_secure_pwrc_mem_power(dom, true);
+
+		ret = pm_genpd_init(&dom->base, NULL, is_off);
 		if (ret)
 			return ret;
 		ret = devm_add_action_or_reset(&pdev->dev, meson_secure_pwrc_remove_domain,
-- 
2.56.1

