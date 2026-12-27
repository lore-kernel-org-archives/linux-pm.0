Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346138;
	b=2DlrlOL1bRyk5oc0OO1rGfoi8bP/g5+fAB9pX6Ow0pCmudUCoDMqHjZPpMIdwO+55waj
	 6MbHpa1QxiCSqMnC0TB24dysswDE0Qd9GY0JsLoSt+vSIljToBgTgvg4Wijn9BnCNp7g8
	 Nvl7+NXmvPR44SZaIMs2LKm/r87DhcfJV5DNBhM5yQXXnifJXZuJIqLUhkrcKPVGVBbKl
	 NwUZQGXlsaLcascrUqXUfICCnk1SReYeY7XYP1kh+r4vFNtePmH+Bw9rdhfg70r92eNQT
	 SOqfzugXW201WRxI1MNwpMFP1soAXuCupax/ec+jLrC8h/JiMCUhQ9TDews3gmaNR9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346138;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:Date:X-OQ-MSGID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0cbBp+6LkebpHjj8FLg95NZ3XLl7+ak0Z9Yt5HgEMoU=;
	b=JUpkguildXhC3L0kro4y2Tza26lXqUCZfd2ORkYDfuQCzUc0gB02iDAlAYZq2gvoqn8v
	 KMGTaADAkTxpyJhYqOV+ghAADrkP0Y8ajOsxkuuJ8IgfkOcgkXqa0eiLnMtqZF08We/jV
	 /9FPahb7v8Eg47IR7RrUlG14WIK3eNQsEFDH6LC5fMEaAxm9OtkeoBjBU1lFakJrJhsyB
	 2yNqGXfBRIECFyiThxo8dDLSxbiVavuMczK8L/imAEvpwwxV9lLDic2aG7SHsvtlehvjg
	 NBp+CqxhX1ypt2LuqV6XiXcEaeVDuhDiEas2v5Ydfc3Dn775kc/KnaevLoUb9fygrrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vip.qq.com;
	spf=pass smtp.mailfrom=vip.qq.com;
	dkim=pass header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=bFlfHuVo;
	arc=none smtp.remote-ip=162.62.58.216
Received: from out162-62-58-216.mail.qq.com (out162-62-58-216.mail.qq.com [162.62.58.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEDEA606A31F
	for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 04:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEDEA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=bFlfHuVo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798346132;
	bh=0cbBp+6LkebpHjj8FLg95NZ3XLl7+ak0Z9Yt5HgEMoU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bFlfHuVojf0u5wpVXQu7TNMZ+cDlkVs3mtV4pGXEbEJ0BvJ8zIKw2EjrCDry36dMC
	 eKNFLd+mb26C57mAN7Yxxto0StgpNydxmljv8WMHRyBf9VUvE8/70gBawJLu6IbpVZ
	 Ho6E+ISyMy6SXHPPrcP4JvWDM0u5/CSc8yQ2emMU=
Received: from localhost ([122.4.102.198])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 8DEBCC0C; Sun, 27 Dec 2026 12:35:30 +0800
X-QQ-mid: xmsmtpt1798346130tak4yiv9m
Message-ID: <tencent_8E9C9D57F37E2EC95900626D47F8C276B008@qq.com>
X-QQ-XMAILINFO: NxF5De9alh3H2A3dDQFqyNnJvNycVCUz4dGIHS9hTEF9MaLOLzdc3zNM50iAGk
	 Qo6Nq0SICNr6hkLnPgv9XPA03NvFuu223wecKA78dY79ouTEzFyZvJIhuaC/hdkmhQZj+Pa7k5nU
	 hC0iTPPgOXvyb99XnaSoTHfO1ymOyw2aJTqbEx0odhU47/edGoK8yYAT/Zq3SPL/3tvyXpdC4yLO
	 pzyqrJ5rLQyMYo8kwLkFMJMIW/7tqZL9cdTp80941iG6bZkZD2byRWmDCBsuYgNhuqMdJfJUqQUw
	 L4U9woWbsEuIBLsAqBw5vTDiWwLgk7REjo200m3xaK1onTYDx3xPan+V4GDEYXbmfR8QZIYfkiYw
	 115N/xE/9/w+Vzz0DDbMKw37e0VTN2CyoFmxbF4gPGdbLGyeyikl+kEKwxbhn6zgNopzsgEiGCX9
	 +9k+1JvPCTWrLFilf0y16KUfUwlD7QTwwe2M6O+Ee64C6Tn3g96ADHIJ71bOiEtAgELC2kjAk8eL
	 suoFzvuvxER6Bxdl45XPf5gvHyMy9gr/44ErcPGBomJ5tXUKbtruaMjpTdPyma8pd/7nDvlLhoaR
	 92/vTzQq1n4LpMBw5y+n8yO0ZQTMECcGUaU5Zqdr8Ha7iIdEfovKlHPof+M+Yilzkv4Ny7+8yS99
	 NfeSaJaUk0XK8dXoZwooKWW55DsDXlhTuZwln2R9M4DPL7z1yjjxWQcAS6mq0+DIZNWRoCxUd4QE
	 U9xYN2+BzpXROIJKsfb7+NmNCKzOLDRK1f+wJkc/F+PxfqOv/G7NNRHCLgJ0gu8SbSaOKfLRDNZB
	 aBQrhdeYUstDWzhZbZmr87tJAzkz7wk/dh1OFvkP6YaOGCJA9OGLYp4XYAGJy+ctXLXYOEyW0MuZ
	 l15XDV3fQgMYAl9lZyhsFcttx2HTKVbCorwj3enaK90Fw4DqemgGaWjuqJ/VZN+YavJA3Fcar/zt
	 rcnd6CGKQziP1jgShA6XojKD6JeYV2TBsG1LigA20fZHhmKgmjWPHa4CVa6zDMRwy7HetVzE+5G2
	 0XjmgQSfUCkJ3vCuglxMWHwDxpso/cTLcucjAp99P8YLVvDTAKTAJhcisR5V6PugqLPrW3XPL6c1
	 Z3rNametBE59VUXBSFl0UDK2YWnQ==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
Sender: pnut@vip.qq.com
Date: Sun, 27 Dec 2026 12:35:30 +0800
X-OQ-MSGID: <b5628b5c1681c1868aef26d3b3216dff@vip.qq.com>
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
 Chen-Yu Tsai <wenst@chromium.org>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 Ulf Hansson <ulfh@kernel.org>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Heiko Stuebner <heiko@sntech.de>,
 linux-mediatek@lists.infradead.org,
 linux-pm@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] regulator: of: Use node parameter in of_get_regulator()
 fallback
In-Reply-To: <179833162495.962067.7538941819890139930.b4-review@b4>
References: <20261225-b4-regulator-of-get-node-v1-1-60bbd92f572d@vip.qq.com>
 <179833162495.962067.7538941819890139930.b4-review@b4>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

On Sun, Dec 27, 2026 at 12:33:44AM +0000, Mark Brown wrote:
> Sashiko reports I think accurately that there are some MediaTek boards
> relying on this bug so we need some fixes there to go along with this:

I get the same result from the DTBs and driver. Please leave v1
unapplied. I'll drop the stable Cc and won't request a backport until
the compatibility fixes are in place. I'd use stable+noautosel if
needed.

At f0457033b I checked 14 MediaTek SoC headers and 173 board/domain
pairs requiring a supply. Only MT8188_POWER_DOMAIN_CAM_VCORE (29) loses
a match, on these six boards grouped by shared include:

  mt8390-genio-common.dtsi
    mt8370-genio-510-evk, mt8390-genio-700-evk
  mt8390-grinn-genio-som.dtsi
    mt8370-grinn-genio-510-sbc, mt8390-grinn-genio-700-sbc
  mt8390-tungsten-smarc.dtsi
    mt8370-tungsten-smarc, mt8390-tungsten-smarc

The current fallback searches all of spm and picks up MFG0's
mt6359_vproc2_buck_reg in a different branch. With OF and REGULATOR
enabled, v1 searches only the CAM_VCORE subtree on fallback. If probe
reaches this domain, the optional get returns -ENODEV and scpsys_probe()
exits before registering the provider. The Geralt boards specify VPROC1
directly.

Chen-Yu Tsai flagged missing supplies on the MT8390 EVK in v9 3/3 on
2024-09-30 and mentioned getting the supply on first use:
https://lore.kernel.org/r/20240930044525.2043884-4-wenst@chromium.org

Angelo, Matthias, Ulf and Chen-Yu, could you help confirm which rail
actually feeds CAM_VCORE on each group, and how best to handle deployed
DTBs? Updating those DTSIs alone won't help older DTBs. I don't have
evidence to assume either VPROC1 or VPROC2.

KEEP_DEFAULT_OFF skips initial power-on but still requires the lookup at
probe. In mtk-pm-domains.c a NULL supply would let power-on proceed to
remove isolation. For a missing property, could we register the other
domains and fail requests for this subtree before touching hardware, or
acquire the supply on first use? We'd need to preserve explicit
supplies, real errors and -EPROBE_DEFER.

This was static analysis of nine external call sites and compiled DTBs,
with no MediaTek runtime testing. I built 836 board DTBs (122 MediaTek,
273 Rockchip, 430 Qualcomm, eight Renesas and three Freescale) and 14
MediaTek overlays separately. This doesn't cover arbitrary overlay
combinations.

Of four optional calls, I found no comparable new provider failure in
the i2c-core-of-prober, hd3ss3220 or qcom_pmic_typec_port cases checked.
The two bulk users, pci/pwrctrl/generic and pwrseq-pcie-m2, ultimately
use regulator_get() on the same device. Of three normal calls, AC200 and
AC300 have no matching PHY package in the in-tree DTs.

The third is Rockchip. Across 49 RK3588/RK3588S/RK3582 DTBs, 72 of 74
potential lookup changes lose a phandle. On demand, NORMAL_GET can then
use a dummy with full constraints if it is ready, or return
-EPROBE_DEFER while waiting for it.

Heiko and Sebastian, could you check actual power transitions,
especially on rk3588-evb1-v10 and rk3588s-evb1-v10? On both, VCODEC (13)
goes from the GPU (12) supply to vdd_vdenc_s0 on VCODEC's first child
RKVDEC0 (14). Each also has one NPU lookup in the 72 above.

Thanks,
Ruiqi

