Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942264;
	b=uFsRB/7oEw/8+KEHkZ1JmY5tei2kQ/UgYA6IjC+0gPw7JYq3kjil4XflOhL8z19S/qoH
	 N5AOpBE1qRRm7FgIgGhyVdimbRTVtdb9tqXuP8EeAeP5WL98lhYFDBmn4UqX45BBN5CKz
	 rsJSxrVRbxbmJKC1V+KggFNDaW2aE//PKQjHfjnq+U8DsxsViR2m0FUi5qxMJ5JNwiQYo
	 KfY7QmwfAKlK5tY0UC909Sfh9Kq7HB4KKCmuEwMuqPoFP08ihw9ucuYIlHE9F/qQ9W3GF
	 ACpsXFgrvQwqpkg+Gx/ee0IxvnC6N6sC3ZfkUs2ywaJTs6+pJFi1mr2uzGkmpVCnWwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+yJGrBReYmymf1PSKFfp2u/LrIEyrsbVv/I91Oqm2Po=;
	b=AoLFny375FMtSSEeA4Lrc9Oq+f5jmbBp3ihxPyzaORmdeTRWGjhRZ8Wrhtt1XpGDJoP2
	 +hTuOxOEkfTVUwdIiqmwasDeiGIzro7mpt3OZzZbuaWgng+w6yUXK4BdjdltR9rdA29fy
	 DUV5Au3bLu6l8oi7xbRBmoEL8ry2XvrE/t0MVvomc+DD4KDI8maJ7L1xUWtaK2EC//xnx
	 8Z7OaBVtXg7GSan0Vw84Y7cX50+bwruvXph7IPYF0kJeIMhwraeqvsuzK+384FlCElEpw
	 L+fFmrmpOf4XeLQdPeV6LT2HBHO4NZxe7Asv19xU9enh+OzzU7SPzlZTfJ8iWM9Z2CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIQhWumj;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 719AF606A6A6
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 22:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 719AF606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIQhWumj
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so727545e9.0
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 14:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796942262; x=1797547062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+yJGrBReYmymf1PSKFfp2u/LrIEyrsbVv/I91Oqm2Po=;
        b=nIQhWumjaQJ8WoksYjHNgPVt+vh7qIQQ0nSDYAWiHE9yyp8soQ+h6CsVgpsqpRN41E
         REtc2fOkt/bzjW9MDKwo5vWJYoPO/8k968ksLvxfwFKvcGuMNpO1EVZFjfcnMLyDxrRq
         toFswkGk/bUI6uYj8q3qlkH+uRUuSxxgod+TPzoF9gWJefGcU3TyPJYmWgdcu9DCz0qm
         zLoE21+zDZyUjytNZcMoVAvJIakiO3SFqYj5FOpQmnaqcmBb6ZCb8QPxP5dGlB/ljyuB
         GP04+pbtyB09NHpfKsw1sw+wB4iJLaoY4hFVSNe1Na8edqRH1+YdHJCYEhqTHYu6Umea
         pzug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942262; x=1797547062;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+yJGrBReYmymf1PSKFfp2u/LrIEyrsbVv/I91Oqm2Po=;
        b=oHRkPKVLDXxXUDXD2619HeLidTIudgLG4edgF9mk/mXLr4vtpxzv7sreoPI5rBtIyn
         YD7QsXjB4tsHXgftpp9rQ9xsnPu+TtHnieD92QetzlaWISBDmNpk8ZMovJFoIiFppkMz
         RGmhogR9mUa6PEykp4wW6h2MVLKAA6zqvdrUv3Sh/lFqFd/DMbzb8UKQxzbAqZsXoj0w
         eoHXspPKtu5zrUHiGHM0hNot1OEpCDk6faTy759wJf2NuyAdKnmoOZTXJ24ml05xZ8pb
         pw/DTozXpnveZI3gTYPeY2mkO/5Iv7+nbToT6io+HA1dM/ohPe3rAOUAZLrBSdn5jcMs
         d6gg==
X-Forwarded-Encrypted: i=1; AL+hErHCAOKs8qSABmJche655CkbFCIy0eKd5SlxUvBavt5VeuOWLYLku+hKng5dDNoRwYTypCj7/Ay7lg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/FLaumSceOlYD2nlQHXMF/CVmbBdTMqyDVgmuJz4kYICCfQngS
	Zx41W7M+nhlIlVFm60UmFW1+deyVuAl4b2fKMYmsImpuncoeakTbTdK8
X-Gm-Gg: AZFdTZdJVn6B1jI70C5tQRuVNqdvHUNxifxYVBRRhLGJpEyL9NmGWwUI+mv6p7GYogd
	U638gEZ9yE1OJSohnKsuoIlPFAM0rNBu8/BDhzknDjBaGfFLyKox9FLCqyeNd3kF2Spxf8QoqWM
	L9YQOQm7JmdI3yJpXsPcrzK4OBjrEAFbPfWMZe8FjT31WWsdZL325lIhgIWXHPWxLeKpduI0oEa
	261Q8qUUmkN5r0g42kmKzaW+Rcq152Fi907FJ4HwQf+qyrVnJxCefJqiwvK2M58gBxTAzaGd246
	ySvCVjAsaSpe1j1Q9lcu2/lJ4hw8fMLsBRQDNrEONg2nTS3ZTx3fhrMj97AcZdWwQkbY5mPYXUk
	96OwwXwIC4E7nCQ4L5FNJH4uSaGFg53ax5YLEvZu02Yf1HiMekcwD1emt1LTpbMdQN4ddU1hHPO
	d9PCpcLITciK7llCSc9VQfZvwwIeczNFaD2u3nb/0dpA4Hc4HHNUIIC7fqnVxGtU2XV7lG1Pj7g
	jLs5rTqK9b2AMesxZoSCj0arUeDBQQsOHsTfISZ76gha6IU7sCXtH3NQBIgYUGVh9B1nIXN7w6e
	9TPA79U8qbo8pTAk4Yunrf9P8v8tEO26cTIRG2MebHYyljVddVxbHHp70TWrCbQsdhglAPUY5pI
	627cJ8rgfJ/f+XPMYTbMcRoWs7cazxxCCa9lPjP3NW3o=
X-Received: by 2002:a05:600c:8590:b0:4bb:cc50:1ff7 with SMTP id 5b1f17b1804b1-4bc282a1f6emr8002405e9.2.1796942261734;
        Thu, 10 Dec 2026 14:37:41 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1c6csm1190748f8f.14.2026.12.10.14.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:37:41 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Viresh Kumar <vireshk@kernel.org>
Cc: Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] OPP: Don't let opp-level override the required OPP of the same domain
Date: Thu, 10 Dec 2026 22:37:15 +0000
Message-ID: <20261210223715.3899989-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Since commit e130ca9d4873 ("pmdomain: core: Set the required dev for a
required OPP during genpd attach"), a device with a single PM domain and
required-opps in its OPP table is its own required device. _set_opp() then
programs that PM domain twice: _set_required_opps() sets the level of the
required OPP and _set_opp_level() sets the opp-level of the device's own
OPP. Whichever runs last wins: the opp-level when scaling up, the required
OPP when scaling down.

Before that series, _link_required_opps() handled this case itself: with a
single genpd as required OPP it copied the required OPP's level into
opp->level and warned if the DT also had an opp-level, since both would
end up in dev_pm_domain_set_performance_state() for the same device. That
code went away in commit 0880d087c98a ("OPP: Drop redundant code in
_link_required_opps()"), and nothing replaced the "required OPP wins"
rule.

That became visible when the Qualcomm PCIe OPP tables got an opp-level that
holds the link generation (1-4), which pcie-qcom only uses as a lookup key
(sm8450, sm8550, sm8650 and x1e80100, plus the hamoa pcie4/5/6a tables in
linux-next). After link training the GDSC of the controller is left at
performance state 1-4 instead of the RPMh corner from required-opps, so
the controller has no effective vote on CX.

Seen on X1E80100 (Microsoft Surface Pro 11): pm_genpd_summary showed 4 for
gcc_pcie_6a_gdsc (NVMe, 16 GT/s x4) and 3 for gcc_pcie_4_gdsc (Wi-Fi,
8 GT/s x2). CX only stayed at its corner because of other voters: with the
two USB controllers runtime suspended it dropped from NOM to SVS with the
NVMe link still at 16 GT/s. With this change the GDSCs report the levels of
their required OPPs (256 and 128; the DT of that kernel asks for NOM at
16 GT/s on pcie6a) and CX stays at NOM with USB suspended.

Skip _set_opp_level() when the device is one of its own required devices,
as the required OPP already sets the performance state of that domain.
This restores the old behaviour without touching the DTs. Devices that
use opp-level without required-opps are not affected.

The problem was found, and this patch and changelog were written, with an
AI coding assistant (Claude, Anthropic) while debugging the CX corner on
that machine; the measurements above come from the device.

Fixes: e130ca9d4873 ("pmdomain: core: Set the required dev for a required OPP during genpd attach")
Cc: stable@vger.kernel.org
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Tested on X1E80100 (Microsoft Surface Pro 11) with a v7.3.8 based kernel
    plus this change (same code in _set_opp() as in opp/linux-next). Only
    build-tested on top of opp/linux-next (arm64 defconfig, W=1, no warnings).
    Not tested on sm8450, sm8550 or sm8650, which have the same kind of PCIe
    OPP tables.
    
    The other way out would be to drop opp-level from the PCIe tables and change
    the lookup in pcie-qcom; this patch keeps the existing DTs working. Konrad's
    RFC "Centralize the ownership of power rail votes for Qualcomm clocks"
    would drop required-opps from these tables in the long run; this is meant
    as a minimal fix for the current code and for stable.

 drivers/opp/core.c | 38 ++++++++++++++++++++++++++++++++------
 1 file changed, 32 insertions(+), 6 deletions(-)

diff --git a/drivers/opp/core.c b/drivers/opp/core.c
index 4ccce7b6afcb..da9ac18f4c36 100644
--- a/drivers/opp/core.c
+++ b/drivers/opp/core.c
@@ -1196,6 +1196,28 @@ static int _set_opp_level(struct device *dev, struct dev_pm_opp *opp)
 	return ret;
 }
 
+/*
+ * With a single PM domain, genpd makes the device its own required device
+ * (see genpd_set_required_opp_dev()), so the performance state of that domain
+ * is set from the required OPP. The device's own opp-level must not be written
+ * to the same domain as well: whichever is set last wins.
+ */
+static bool _opp_is_required_dev(struct device *dev,
+				 struct opp_table *opp_table)
+{
+	int i;
+
+	if (!opp_table->required_devs)
+		return false;
+
+	for (i = 0; i < opp_table->required_opp_count; i++) {
+		if (opp_table->required_devs[i] == dev)
+			return true;
+	}
+
+	return false;
+}
+
 /* This is only called for PM domain for now */
 static int _set_required_opps(struct device *dev, struct opp_table *opp_table,
 			      struct dev_pm_opp *opp, bool up)
@@ -1332,9 +1354,11 @@ static int _set_opp(struct device *dev, struct opp_table *opp_table,
 			return ret;
 		}
 
-		ret = _set_opp_level(dev, opp);
-		if (ret)
-			return ret;
+		if (!_opp_is_required_dev(dev, opp_table)) {
+			ret = _set_opp_level(dev, opp);
+			if (ret)
+				return ret;
+		}
 
 		ret = _set_opp_bw(opp_table, opp, dev);
 		if (ret) {
@@ -1379,9 +1403,11 @@ static int _set_opp(struct device *dev, struct opp_table *opp_table,
 			return ret;
 		}
 
-		ret = _set_opp_level(dev, opp);
-		if (ret)
-			return ret;
+		if (!_opp_is_required_dev(dev, opp_table)) {
+			ret = _set_opp_level(dev, opp);
+			if (ret)
+				return ret;
+		}
 
 		ret = _set_required_opps(dev, opp_table, opp, false);
 		if (ret) {
-- 
2.43.0

