Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798706814;
	b=HCMj5+W8zbVWPPB6NCVJG0Mc8Jer5wI81ERotbBwI/rCbEBT76xyBv8A0EfLQxvIVgdU
	 RwV+U/aGcQXw7O8oKdnIVi/uFfvXBgwuJTbTpG8RwGHNE856lp+RVRXN7HKsfq8ZZJLYz
	 UGGD4MpHMDh+7t4b+CSL3ZomlKdrtRXb2yIN56uftum8mUA6gtgmdRO+Z2eE+H5UYpQIw
	 91RrYRr8lfitnDl13OaR6CUqgyFAZ/1YkEgqEXK5UXmgOnq+tEAVBwLksjeE1045CtrzM
	 MjBaJfmB8k0I1T8LNbVM1YZeg0XCiIUEtjwSyAYXyfy6e8FwX2vH6rHQxWWuKUr/d/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706814;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=hLyrr86fx5uhEIXnh9Zn5kJHrcB3ADhg9YF0mzCekDo=;
	b=X3cPUBHKRHwNvBsEyNryk1oYP7YDxqiZ5/GE8OajSQPOsDNeI4WVvYX8hfLYedAI0dAW
	 3xCZqR3qIiZgFPnpT/kfwRGue34jM1TxqrW3CM6vEiRbUAYUGNVAHQQClUB17xrHTwwKk
	 eQZghS4yOUuNXttC0U4b5JKTPrDr5tUiU8H5/Hvj1cQR0Bjfxlm1K5HJHl9T5MJMEriyQ
	 VNNaO2NbWRCAIeBf3KXVFeYRyjWhXbDgqJ3/AV5x2C21uDVUJ/ltprbnpHxe4fK7KWVeN
	 DbOZgDJ/mOGAytwbZc1brK1fAIcHvPhO8Njq92LwLI6SgAUBuAfLeCv2IcZNhdv5oDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=adinetech.com;
	spf=pass smtp.mailfrom=adinetech.com;
	dkim=pass header.d=adinetech.com header.i=@adinetech.com header.a=rsa-sha256 header.s=zmail header.b=SMBvi6Td;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
Received: from sender-of-o52.zoho.in (sender-of-o52.zoho.in [103.117.158.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE1D0606A31F;
	Thu, 31 Dec 2026 08:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE1D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=adinetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=adinetech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=adinetech.com header.i=@adinetech.com header.a=rsa-sha256 header.s=zmail header.b=SMBvi6Td
ARC-Seal: i=1; a=rsa-sha256; t=1798706789; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=RFxSJpyw5wByMhDExGDm6yUUpoyOVXOxIG9+RMEgThkpsYz80mal+Lg4a4Tfr0A3j1j9NGR3zHFu0J5QJjiYk0Ao+SnC2cSaLOcMmB9c+SFD9namP1NryWe9uJNegG4HzXh/9kFu63NAzV1k4ifD+3SQDV5w9+8LuMQhlOVMo50=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798706789; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=hLyrr86fx5uhEIXnh9Zn5kJHrcB3ADhg9YF0mzCekDo=; 
	b=dCXHC+veQgeBs636DOcgl0l18SYApMFvVO8mrO8TIWpF/Zgoy0CHq7tEaJDrN8E2pJanGEc0Mmqpsntssj1oW9AM/XcIvkPRYxZeNU+s0XmteR8ixeLgEwwo+MizPpVNIyFbLzm9NL2Hp7I05pqpAPd33x0WfzQnFTVSRyqdVqg=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=adinetech.com;
	spf=pass  smtp.mailfrom=hello@adinetech.com;
	dmarc=pass header.from=<hello@adinetech.com>
DKIM-Signature: a=rsa-sha256; b=SMBvi6TdGykX06kgmcunNbEWN9TsXqIDrnjyH8yH+Pul6vcYe3CWPIlzAFi4f8gj5cOwuMny0A54MintzX6DPmNGYeW4VZrKieTixe3F/ohhtiz5jUeUgxhA/wWMdkixdQ2fXzHZG2G1LndB7MaPMieecuVJgX57bLYzaDJCCt4=; c=relaxed/relaxed; s=zmail; d=adinetech.com; v=1; bh=hLyrr86fx5uhEIXnh9Zn5kJHrcB3ADhg9YF0mzCekDo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798706786827854.5482983687219;
	Thu, 31 Dec 2026 14:16:26 +0530 (IST)
From: Adine Vikash <hello@adinetech.com>
To: Val Packett <val@packett.cool>,
	Marc Lainez <marc.lainez@gmail.com>,
	Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Adine Vikash <hello@adinetech.com>
Subject: Re: [PATCH 2/5] power: supply: add Qualcomm QGauge (qcom_qg) fuel gauge driver
Date: Thu, 31 Dec 2026 14:16:22 +0530
Message-ID: <20261231084622.27803-1-hello@adinetech.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261112170841.2189322-3-val@packett.cool>
References: <20261112170841.2189322-3-val@packett.cool>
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
X-ZohoMailClient: External

On Thu, Nov 12, 2026 at 02:07:28PM -0300, Val Packett wrote:
> +static inline int qg_raw_to_ua(s16 raw)
> +{
> +	/*
> +	 * Hardware convention: positive = discharge, negative = charge.
> +	 * Power supply class convention (ABI): positive = charge.
> +	 */
> +	return -div_s64(152588LL * raw, 1000);
> +}

Hi Val, Marc,

Thanks for working on upstreaming qcom_qg!

Just a heads-up from PM6150 hardware (Realme 8 Pro / RMX3081, SM7125):
Qualcomm QGauge ships in two current-ADC full-scale subtypes reported in
PERPH_SUBTYPE (offset 0x05):

  - 0x03 (QG_ADC_IBAT_5A):  152588 nA/LSB (+/-5 A full-scale, e.g. PMI632)
  - 0x04 (QG_ADC_IBAT_10A): 305176 nA/LSB (+/-10 A full-scale, e.g. PM6150)

On RMX3081 (verified live via SPMI regmap: 0x4804 = 0x0d, 0x4805 = 0x04,
and cross-checked across full 0% -> 100% charge/discharge cycles),
hardcoding 152588 nA/LSB in qg_raw_to_ua() under-reports battery current
by 2x for both POWER_SUPPLY_PROP_CURRENT_NOW (qg_read_ibat()) and
POWER_SUPPLY_PROP_CURRENT_AVG.

Reading QG_PERPH_SUBTYPE right after QG_PERPH_TYPE in qcom_qg_probe()
and defaulting to 152588 nA/LSB for anything other than 0x04 fixes 10A
PM6150 boards without changing behavior on PMI632 / 5A hardware:

+#define QG_PERPH_SUBTYPE		0x05
+#define QG_PERPH_SUBTYPE_IBAT_10A	0x04
+#define QG_IBAT_5A_LSB_NA		152588LL
+#define QG_IBAT_10A_LSB_NA		305176LL

/* In struct qcom_qg: */
+	s64 ibat_lsb_na;

/* In qg_raw_to_ua(): */
-static inline int qg_raw_to_ua(s16 raw)
+static inline int qg_raw_to_ua(const struct qcom_qg *qg, s16 raw)
 {
 	/*
 	 * Hardware convention: positive = discharge, negative = charge.
 	 * Power supply class convention (ABI): positive = charge.
 	 */
-	return -div_s64(152588LL * raw, 1000);
+	return -div_s64(qg->ibat_lsb_na * raw, 1000);
 }

/* In qcom_qg_probe(), right after checking QG_PERPH_TYPE: */
+	ret = regmap_read(qg->regmap, qg->base + QG_PERPH_SUBTYPE,
+			  &perph_subtype);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to read peripheral subtype");
+
+	qg->ibat_lsb_na = (perph_subtype == QG_PERPH_SUBTYPE_IBAT_10A) ?
+			  QG_IBAT_10A_LSB_NA : QG_IBAT_5A_LSB_NA;

(Plus passing qg into qg_raw_to_ua() in qg_read_ibat() and
POWER_SUPPLY_PROP_CURRENT_AVG.)

Happy to send this as a follow-up patch once qcom_qg lands, or feel free
to fold it into v2 if you prefer!

Best regards,
Adine Vikash
