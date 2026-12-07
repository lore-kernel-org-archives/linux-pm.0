Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608236;
	b=YIW14Q+h7x5+EhUMLYH1Z6XzHS/Tpw81DEUlf8KeBsPFjnBX15OJFZSKtcdiTDfHoiae
	 e5F+Qwrf+X4Hdd8X5OHaPfrW3/fUgdWU7tIOexeINy7dx4X8rMJQXc9jxHzRonS7z7Vux
	 0k8QJqrgCM9r3e2zJsxydwdB0X/bkwu20w6O1t4ainuV9y2bT9ovwzefT5/LnN9Y/SJNo
	 ZeKbETacnrn6rMl6HkdqNsuvcMdIoaYC4ct1bCHDaK69dsEVUSyTwVSXGVhoNtugZv1Zn
	 zTpEmqb22mAVz24CBWmnPIdHO4OSYnbQ59Gqc7b1QXajAXLK8RQ4FkxcF4QyRnq30rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608236;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=7/N1bFW85kQZx1FHr4UsXe+rWwxDEf6fk86Nqsif0Kc=;
	b=4PKyAUw0sdKH8UaXpJ1zpIsQgW8xtZWEK9vSmOeQskmN9Dy449F/2WR4G4IdP+aK71Rb
	 +QXlNbY8NeTXEQzKYhUu5NEPDAG4JG64zmdBo/Z3CjyLwuJ0AAaFxReHSYDiXS7OZm4GI
	 vncF+IOnPqO+HK2cJP2wCBUwsQ6AbsdRyR54pf0UY5lVgda6uMpwQXABSVDtuFfJEWaJv
	 f1aEwW3Pp9w22tSe+9VmTP0BOBqStrU/FftQ3XZ1EZGvcoqsvArsBiVLqS9R6kN3XWucF
	 PSNEqtsYsx0biATZC7mP3C4lLXOp/lcbVpDtRRZnx3HYXXuOqXlTwQzbC4hzsnxS9QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L04+wgXj;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OcdlEArd;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C7F606A326
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 01:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95C7F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L04+wgXj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OcdlEArd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608235;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7/N1bFW85kQZx1FHr4UsXe+rWwxDEf6fk86Nqsif0Kc=;
	b=L04+wgXjt0uj2vZgxO5hgd97rzEO2o5XbFWJ1843mkvWs2KX0YD6YqbQWEuih5TvmOcBIm
	H2RSIkFlhMl9vVVNeejh/M3LVonOk61DBeeige4GJrhaoL4xek12VgixuSBRjd376geAZw
	awHNLO2Wis4HfQqdMjzdBPP90Hodl/Q=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-207-T7RVzMd4OTKpz3lnfMMzGQ-1; Mon, 7 Dec 2026 01:50:32 +0000
X-MC-Unique: T7RVzMd4OTKpz3lnfMMzGQ-1
X-Mimecast-MFC-AGG-ID: T7RVzMd4OTKpz3lnfMMzGQ_1796608232
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495c71055bso639736185a.2
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 17:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608232; x=1797213032; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7/N1bFW85kQZx1FHr4UsXe+rWwxDEf6fk86Nqsif0Kc=;
        b=OcdlEArdxziz1Ia/9iJOMViHRP2+4GwR5L40AeYKQYlwE1RYaRDgI1v/SbXD0mnUaw
         KpU18j8CaLtIJjr9pr2bfAHKsI8FkyfUneI7svSUlGQG75mKC1WnyBLgHXBLWHunExlc
         egjerqY827yfzqLdLRwWSZVB7SrccQZ+Sv970U58KKt8WkrVKBAiMMG9zBrrIpOazqs1
         KqusZZLGStDpBy/LJr15P4Trdty0lA2G/Sc2tqO346kuMqUc5+yUwBX16zQ4QCUPJbKD
         IQakoOabrWkGW6/ATPU/qvorVJg5zBHunlW2WD9Lh0uEPuF7A/7n1M8ae5gsAdking31
         bSUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608232; x=1797213032;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/N1bFW85kQZx1FHr4UsXe+rWwxDEf6fk86Nqsif0Kc=;
        b=tW7Xd+0SNc6CpdVCoYqeUeGxM4kFR2h4ijsbEJnKQed/Y4i7Mb/X009pOAz5Hm0BBk
         dgugfGZw9anEgIg0YfRpBmVa4HouzDfyCdo4lbShkR1cYW6KKjboyPkv3Y11TzJR26Lv
         X2zDERVp8Cw1Iu2Yxzxu8cyumL03tfeMDtEg0fibk9O6zB9oGkI8AEy7ntvyGPLUpm8i
         2dMyZs1kNPR+F49bg71GFFXJA0JzdVK9h40DfGU2MNl5hd81S2HWYypxBm7fxSo6fvYo
         mYVrBf48wIPr38g452ozCd5mbIqrEyZb6siY0LOSJFeMdP1TWAluGQ0Elm8Zl/lyBhkT
         UP8A==
X-Gm-Message-State: APuU4Z/iEP5FQ4REWriY8VXWlTIYc9weTSoG1xgf1pVveyuWRA9qylDz
	1EXOVObuRcBeP571PJtUuK6GfLJzTm7ZqmMO19RRh/esc+3xUZl5Utb983/+X3Rg0TPbUBKdsOf
	2DhmF5SdKMhWEVquiESSuKe5soFESFx0RjeAmU3Goh/pxpm8HTH6gryhIWOz/
X-Gm-Gg: AZFdTZd4mP9JPbhSNZr+eKleb8mPypSj98L0sXcFCou4YLvkWmZw1+Qxh48HgRVPSE2
	RxSgFl5zglt9uZj2JGfGLUL77/8G3IGMHELZbtkK+PEYcn4Ky78OyLwysyn/Q+xxuIEtOfP9p9Y
	je3dEGpVjpygMUPl1WvW5/X1XJQzdIA8ViDD0NEHBAXmpCjLESQ/lDfKwwNySyHCnwZ7XOBKifb
	sjFDCz1rF3pZ2ZapDzAO4mLmKbZxQLxxQc+AJ93j7XP2wtevQC+VM1jAGibpiitKXIKkwLOXNXS
	uLvoz2Pag0cGFji8cnRuzMpN6qCNwdAWXtCZCYOxT3OGVegc+gSiD+uV0EiPs+Fy3FlM9EUZEWm
	lpm6D4cra7jbGDV0vv10L7ZZP2KYjam7ahgyqR6VcBRSYYol62XhDB7ceTFZo7R59RrCL+VR9cg
	aAZoCJobp1FG/jOR8KJjKpiT/Xu9pbBliLuNEOnZB6oV5t9D0r2gq3rm6r
X-Received: by 2002:a05:620a:1720:b0:93e:6620:bde7 with SMTP id af79cd13be357-94a8279b6d5mr1590063485a.20.1796608231924;
        Sun, 06 Dec 2026 17:50:31 -0800 (PST)
X-Received: by 2002:a05:620a:1720:b0:93e:6620:bde7 with SMTP id af79cd13be357-94a8279b6d5mr1590059285a.20.1796608231333;
        Sun, 06 Dec 2026 17:50:31 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:30 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:34 -0500
Subject: [PATCH v4 1/9] clk: implement sync_state support
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Xuyang Dong <dongxuyang@eswincomputing.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=11550; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=f9F22SoJ/paTHlLNe3H1qCfaJzPqwlMPi3JPKg3EFTI=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBC4vZ00/HPtiWerPJd/TRPmP/Um0yltkp8L+eG7tk
 dkHNNM7OkpZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZjIZAtGhmY9Ka0/2h8KNQNl
 FgWY90aybl8/Z7LL2aVxqxX9j17NzmX478PEqfJkgUHsRc6nohK8pnPe79TbxBFsKJ+vK6HgOKO
 EEQA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

The existing support for disabling unused clocks runs in the late
initcall stage, and it has been known for a long time that this is
broken since it runs too early in the boot up process. It doesn't work
for kernel modules, and it also doesn't work if all of the consumers
haven't fully probed yet. Folks have long recommended to boot certain
platforms with clk_ignore_unused to work around issues with disabling
unused clocks.

Let's go ahead and implement a framework-level sync_state callback for
the clk subsystem. There will be several stages of disabling unused
clocks:

- The first phase will be executed at late_initcall and it will only
  disable unused clocks that do not have a struct dev.
- The sync_state callback will be invoked for each clk provider once all
  consumers have probed.

This is based on previous attempts by Saravana Kannan and Abel Vesa
that are linked below.

This change was tested on a Thinkpad x13s laptop.

    [    0.351407] clk: Disabling unused clocks not associated with a device
    [    0.353815] qnoc-sc8280xp 210c0000.interconnect: clk: Disabling unused clocks
    [    0.354524] qnoc-sc8280xp interconnect-clk-virt: clk: Disabling unused clocks
    [    0.355034] qnoc-sc8280xp 1680000.interconnect: clk: Disabling unused clocks
    [    0.355631] qnoc-sc8280xp 3c40000.interconnect: clk: Disabling unused clocks
    [    0.356659] qnoc-sc8280xp 90e0000.interconnect: clk: Disabling unused clocks
    [    7.438005] osm-l3 18590000.interconnect: clk: Disabling unused clocks
    [    7.468504] qcom_aoss_qmp c300000.power-management: clk: Disabling unused clocks
    [    7.787313] qcom-qmp-pcie-phy 1c24000.phy: clk: Disabling unused clocks
    [    8.550242] qcom-qmp-pcie-phy 1c14000.phy: clk: Disabling unused clocks
    [    8.583062] qnoc-sc8280xp 1b0c0000.interconnect: clk: Disabling unused clocks
    [    8.656647] qnoc-sc8280xp 16c0000.interconnect: clk: Disabling unused clocks
    [    9.138892] qcom-edp-phy aec5a00.phy: clk: Disabling unused clocks
    [    9.139034] disp_cc-sc8280xp af00000.clock-controller: clk: Disabling unused clocks
    [    9.247950] qcom-qmp-usb-phy 88f1000.phy: clk: Disabling unused clocks
    [    9.248115] qcom-qmp-usb-phy 88ef000.phy: clk: Disabling unused clocks
    [    9.273304] qcom-qmp-combo-phy 88eb000.phy: clk: Disabling unused clocks
    [    9.299611] qcom-qmp-combo-phy 8903000.phy: clk: Disabling unused clocks
    [   65.389514] qcom-cpufreq-hw 18591000.cpufreq: clk: Disabling unused clocks
    [   65.389651] clk-rpmh 18200000.rsc:clock-controller: clk: Disabling unused clocks
    [   65.625520] qnoc-sc8280xp 1700000.interconnect: clk: Disabling unused clocks
    [   65.625658] qcom-qmp-pcie-phy 1c06000.phy: clk: Disabling unused clocks
    [   65.725678] sm8350-videocc abf0000.clock-controller: clk: Disabling unused clocks
    [   65.739317] qnoc-sc8280xp interconnect-mc-virt: clk: Disabling unused clocks
    [   65.739472] qnoc-sc8280xp 1740000.interconnect: clk: Disabling unused clocks
    [   65.739580] qnoc-sc8280xp 1500000.interconnect: clk: Disabling unused clocks
    [   65.739609] qnoc-sc8280xp 9100000.interconnect: clk: Disabling unused clocks
    [   65.743521] camcc-sc8280xp ad00000.clock-controller: clk: Disabling unused clocks
    [   71.220949] q6prm-lpass-clock 3000000.remoteproc:glink-edge:gpr:service@2:clock-controller: clk: Disabling unused clocks
    [   71.274321] wsa_macro 3240000.codec: clk: Disabling unused clocks
    [   71.278830] tx_macro 3220000.txmacro: clk: Disabling unused clocks
    [   71.282067] va_macro 3370000.codec: clk: Disabling unused clocks
    [   71.286567] rx_macro 3200000.rxmacro: clk: Disabling unused clocks

Note to see the per device messages, you'll need to have
CONFIG_DYNAMIC_DEBUG=y in your kernel config, and the following on your
kernel command line: dyndbg="file drivers/clk/clk.c +p"

Tested-by: Alexandre Mergnat <amergnat@baylibre.com>
Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Tested-by: Neil Armstrong <neil.armstrong@linaro.org> # on AML-S905X-CC, AML-S805X-CC, BPI-M2S, BPI-M5
Tested-by: Xuyang Dong <dongxuyang@eswincomputing.com> # hfp550
Link: https://www.youtube.com/watch?v=tXYzM8yLIQA
Link: https://lore.kernel.org/all/20210407034456.516204-1-saravanak@google.com/
Link: https://lore.kernel.org/all/20221227204528.1899863-1-abel.vesa@linaro.org/
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/clk/clk.c   | 126 +++++++++++++++++++++++++++++++++++++++++++++++-----
 include/linux/clk.h |  14 ++++++
 2 files changed, 128 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4d2cc86bfbeb..2b983fcda3d6 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1513,14 +1513,39 @@ static void clk_core_disable_unprepare(struct clk_core *core)
 	clk_core_unprepare_lock(core);
 }
 
-static void __init clk_unprepare_unused_subtree(struct clk_core *core)
+/*
+ * Returns true if @core should be skipped during an unused-clock sweep for
+ * @dev.  When @dev is NULL the sweep is the global late_initcall pass; when
+ * @dev is non-NULL the sweep is a per-device sync_state pass.
+ */
+static bool clk_core_skip_unused(struct clk_core *core, struct device *dev)
+{
+	/*
+	 * At late_initcall, skip clocks that belong to a device — they will be
+	 * handled at sync_state time.
+	 */
+	if (!dev && core->dev)
+		return true;
+
+	/* When called from sync_state, only process clocks for this device. */
+	if (dev && core->dev != dev)
+		return true;
+
+	return false;
+}
+
+static void clk_unprepare_unused_subtree(struct clk_core *core,
+					 struct device *dev)
 {
 	struct clk_core *child;
 
 	lockdep_assert_held(&prepare_lock);
 
 	hlist_for_each_entry(child, &core->children, child_node)
-		clk_unprepare_unused_subtree(child);
+		clk_unprepare_unused_subtree(child, dev);
+
+	if (clk_core_skip_unused(core, dev))
+		return;
 
 	if (core->prepare_count)
 		return;
@@ -1538,7 +1563,8 @@ static void __init clk_unprepare_unused_subtree(struct clk_core *core)
 	}
 }
 
-static void __init clk_disable_unused_subtree(struct clk_core *core)
+static void clk_disable_unused_subtree(struct clk_core *core,
+				       struct device *dev)
 {
 	struct clk_core *child;
 	unsigned long flags;
@@ -1546,7 +1572,10 @@ static void __init clk_disable_unused_subtree(struct clk_core *core)
 	lockdep_assert_held(&prepare_lock);
 
 	hlist_for_each_entry(child, &core->children, child_node)
-		clk_disable_unused_subtree(child);
+		clk_disable_unused_subtree(child, dev);
+
+	if (clk_core_skip_unused(core, dev))
+		return;
 
 	if (core->flags & CLK_OPS_PARENT_ENABLE)
 		clk_core_prepare_enable(core->parent);
@@ -1579,7 +1608,7 @@ static void __init clk_disable_unused_subtree(struct clk_core *core)
 		clk_core_disable_unprepare(core->parent);
 }
 
-static bool clk_ignore_unused __initdata;
+static bool clk_ignore_unused;
 static int __init clk_ignore_unused_setup(char *__unused)
 {
 	clk_ignore_unused = true;
@@ -1587,17 +1616,79 @@ static int __init clk_ignore_unused_setup(char *__unused)
 }
 __setup("clk_ignore_unused", clk_ignore_unused_setup);
 
-static int __init clk_disable_unused(void)
+static bool clk_subtree_has_dev(struct clk_core *core, struct device *dev)
+{
+	struct clk_core *child;
+
+	if (core->dev == dev)
+		return true;
+
+	hlist_for_each_entry(child, &core->children, child_node)
+		if (clk_subtree_has_dev(child, dev))
+			return true;
+
+	return false;
+}
+
+/*
+ * Returns true if @dev owns at least one registered clock. Used to skip the
+ * (potentially expensive) unused-clock sweep for provider devices that only
+ * provide other kinds of resources (power domains, interconnects, ...) and so
+ * have no clocks of their own to disable.
+ */
+static bool clk_dev_has_clocks(struct device *dev)
+{
+	struct clk_core *core;
+	bool found = false;
+
+	clk_prepare_lock();
+
+	hlist_for_each_entry(core, &clk_root_list, child_node)
+		if (clk_subtree_has_dev(core, dev)) {
+			found = true;
+			goto out;
+		}
+
+	hlist_for_each_entry(core, &clk_orphan_list, child_node)
+		if (clk_subtree_has_dev(core, dev)) {
+			found = true;
+			goto out;
+		}
+out:
+	clk_prepare_unlock();
+
+	return found;
+}
+
+static int __clk_disable_unused(struct device *dev)
 {
 	struct clk_core *core;
 	int ret;
 
+	/*
+	 * dev_shared_sync_state() calls clk_sync_state() for every provider
+	 * device, including ones that provide no clocks. Avoid the full sweep
+	 * (which runtime resumes every clk provider) for those devices.
+	 */
+	if (dev && !clk_dev_has_clocks(dev))
+		return 0;
+
 	if (clk_ignore_unused) {
-		pr_warn("clk: Not disabling unused clocks\n");
+		/*
+		 * Only show this message once for the providers that are not
+		 * associated with a device, which is the first pass of
+		 * disabling unused clocks. Otherwise it'll show up for each
+		 * clk provider as well.
+		 */
+		if (!dev)
+			pr_warn("clk: Not disabling unused clocks\n");
 		return 0;
 	}
 
-	pr_info("clk: Disabling unused clocks\n");
+	if (dev)
+		dev_dbg(dev, "clk: Disabling unused clocks\n");
+	else
+		pr_info("clk: Disabling unused clocks not associated with a device\n");
 
 	ret = clk_pm_runtime_get_all();
 	if (ret)
@@ -1609,16 +1700,16 @@ static int __init clk_disable_unused(void)
 	clk_prepare_lock();
 
 	hlist_for_each_entry(core, &clk_root_list, child_node)
-		clk_disable_unused_subtree(core);
+		clk_disable_unused_subtree(core, dev);
 
 	hlist_for_each_entry(core, &clk_orphan_list, child_node)
-		clk_disable_unused_subtree(core);
+		clk_disable_unused_subtree(core, dev);
 
 	hlist_for_each_entry(core, &clk_root_list, child_node)
-		clk_unprepare_unused_subtree(core);
+		clk_unprepare_unused_subtree(core, dev);
 
 	hlist_for_each_entry(core, &clk_orphan_list, child_node)
-		clk_unprepare_unused_subtree(core);
+		clk_unprepare_unused_subtree(core, dev);
 
 	clk_prepare_unlock();
 
@@ -1626,8 +1717,19 @@ static int __init clk_disable_unused(void)
 
 	return 0;
 }
+
+static int __init clk_disable_unused(void)
+{
+	return __clk_disable_unused(NULL);
+}
 late_initcall_sync(clk_disable_unused);
 
+void clk_sync_state(struct device *dev)
+{
+	__clk_disable_unused(dev);
+}
+EXPORT_SYMBOL_GPL(clk_sync_state);
+
 static int clk_core_determine_round_nolock(struct clk_core *core,
 					   struct clk_rate_request *req)
 {
diff --git a/include/linux/clk.h b/include/linux/clk.h
index db9cf184fd99..6da587c2462a 100644
--- a/include/linux/clk.h
+++ b/include/linux/clk.h
@@ -862,6 +862,20 @@ void devm_clk_put(struct device *dev, struct clk *clk);
  */
 
 
+/**
+ * clk_sync_state - sync_state callback to disable unused clocks
+ * @dev: the clock provider device whose unused clocks should be disabled
+ *
+ * It is called by the driver core once all consumers of @dev have probed,
+ * and disables any clocks belonging to @dev that are unused at that point.
+ *
+ * If a clock provider doesn't have a sync_state callback, then the framework
+ * will set up clk_sync_state() on your driver's behalf. If your driver needs
+ * a sync_state callback, then that callback also needs to call
+ * clk_sync_state().
+ */
+void clk_sync_state(struct device *dev);
+
 /**
  * clk_round_rate - adjust a rate to the exact rate a clock can provide
  * @clk: clock source

-- 
2.56.1

