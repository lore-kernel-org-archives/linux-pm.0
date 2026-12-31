Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737215;
	b=3TibT9SXTXya3Ihs6vM1YZAT2aM0tSjKhxt5zoIWablfHmwriAaQJ3SsphL3Sd8JtlGB
	 QxSJaU5PN6zipghq0Bd3P9PHpWS/ffaM7MCvvNOFT5QjFS6gPEtSLhVCjN+ZKh9/QIWij
	 +pc63rxULl5JKozVWV39KZe5s7vSyn3Hj4Ky8WEjlMGxTu+e+UqbPfZKsGzMmpqJrL5OV
	 HiKvH4slTPp3PMuTo0kTDnmaCAcE65o+60Jq74KOOpn07JCe/JKJkJx4KstYdW+3iW/El
	 LvypSYwOGIBvWDl3d8T4WeE02SfyO2LGSOTlDWttfUJTXBY4E3LA4GEz3Gh/jGvYFoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737215;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=ORZOufeC/TCPPtTNcIE8KLQVINnq4Kzc/xEPgzmJDng=;
	b=LsBDR9eyOdEfWvtRzTii56aghClHBCdMTfNjJ2HdVXqUF2eH4LAXUgaJDqyBkmHhMVWq
	 dzXyEy4PvJSWQzAfbY/2GZVM+NIPeMlbi2zMyb+DZHmXgTxOh8KKSUoiztLdvEWVzeZwo
	 pium0+LSogM7yx1MyYMmeQN4YUQA8yOIpGoBff8vCRuCR159GB4LyQJxoYYj6nQKJ4Jk3
	 /ObpbGmwVWzluwvaMaLo4s5ZWf2h44qoXqTT1JRO37SyP4SUqewls9Hx/N+E59y/9Fx77
	 BB5dWi2SgQsqdWDOB5rzdeBm4MGO2sYThD1cEmKNjYFMMOLHUobKmWLToQlyOqaJURw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=astier.eu;
	spf=pass smtp.mailfrom=astier.eu;
	dkim=pass header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=JtfjApPQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DcGgIcku;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E61606A31F
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 17:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87E61606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=astier.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astier.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=JtfjApPQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DcGgIcku
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 135E37A00E1
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 12:13:34 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Thu, 31 Dec 2026 12:13:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=astier.eu; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798737212; x=
	1798823612; bh=ORZOufeC/TCPPtTNcIE8KLQVINnq4Kzc/xEPgzmJDng=; b=J
	tfjApPQVH0f+4UrNeaiOeJgv9irPrtDrhwGqlbNSZUz5Dx6E85gvjHBpONPtIm/R
	jdg1WVouReQvTVCS8q1j9zJGYSddNdy5IePlox+Hf4I6Braq7d4PWMv1lMBORWKh
	zcyACE2lq+QyTS/dtkkdf2MbiThSEX3efIb5/lBFNm1heOeaAdN+HYdqiuQklkq3
	BFvHBlKbs+U08xhe3u63nMs6r3ntE/rEitcwGkx6CE80SxV6vIg62uuTgA3CPDoa
	xW3VADFxjdWJWxuxN7k6qU7u3ORyQpO6lAj1oVgpNVYhstz1K/LecOmAjNcEkhXU
	ASGXYaGnOvoi8xGs4+D3w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798737212; x=1798823612; bh=O
	RZOufeC/TCPPtTNcIE8KLQVINnq4Kzc/xEPgzmJDng=; b=DcGgIckuTsbSq6QIw
	dfdHxjgslqez9x0kzyl+7S1/WojkKNfS0MDu5F8cBb562f4wPe81N0f7D1oWuCOQ
	KdX0nFw+bmE86ADbreHC/bpCukbX8VvfmmllLJ8+3ZwQIz9O0xi4eKX8XJlHg7ua
	usfoIN4OjsDbbgwmqVH50f5EEoCSYtpTAT12ERwU0gcI513OqZBaO0eFrTc2qUuJ
	ovVqoRif4yistHaRAhyd+xC3NfpAcXjDA1Ac7Gj53WJP37WS1qdfPvKnJTE21wtF
	FgjBxUZ1c2XZTAmBcOa7XpmcpaWCUxysufc0aZDCr0nSp8vfShVEZLbF+nEZewlp
	g55Ng==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=astier.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798737212; d=astier.eu;
	mf=PGFuaXNzZUBhc3RpZXIuZXU+;
	rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:la0tTYjO41wJmgbidTtPj09/XFzEwvR5ww/gocEsPu1cFfW
	NUbwIjHp8TSPbtoOwiWChNSAkJF1rP1RvIdXgIkksSK6UaHjr1CkmwIKfjZM8JuH
	ye7Hkq7rUE/pGa4i2N45s6Exst4R7go5Gh8Vil/n195NmNSdqB7Fdjhv8IPZff4y
	uWCXMQkop9jBN9QnvOU/18b6PXLiUCf7C1lWt0onBbGYXTamICgsI5gm0r0UhLUl
	w5OzO9IOwESQq7vT7B+BkMBpjgaE8tRQ4DcLBX7oBTkXIY77ChUtA+9ck5MS/qGc
	WD7BhcnMNrNsIeTAJAnSJNdC+SJKatPZnDMuPQQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:eOqNM3IKPXmDe3pYUydZOEbvxUBmD4gj1LegUog6aqQ=:1Fj/xdfWb8wp2UfVrQOT+KhYXYGo1TtlvG1KAk8n5W8=;
X-ME-Sender: <xms:PI02ax6YbG6E7rmxPaZXoNKfujO7ZOEJdEbTZljYus_VzyiqwUbBHA>
    <xme:PI02a_VuMebE_XrKj0jEdVIjrEcO8cZ1E7F4KHdZERHbmk_5qUxrm5sz5xR7rAtQB
    9PKDFkTjgAgGRoLpOs2OFYN2hg9HFDq8sbrLs9RU_AqLNKz8v4HYdhp>
X-ME-Received: <xmr:PI02a5JYn_X5KnlbcaBSvB9cEKD6xVBi4dgqg-t6_TVwy1leMKKvgv10ze8JxLCOPVxKUC1TXHqGkHmV0nuV-8TeJ8m4>
X-ME-Proxy-Cause: dmFkZTG1Vi77z0fUMp1ahfLN0GPCub6rBI/W0HA0wz4QT3Pk7G7rxz/xY+3+yKySQi5klV
    fk48XWrUeQV7XHh3wW4P0IgPxWSEmUuGkP7vwpnDNbXo+OVCOo0BdU25PzskpSbB5U28yW
    9Igc2QKTiF/9yc5HqGgyt0fj5zG0XnWKaMxPLZsevFQ/P6BLSXNQOWMXfgXzCaWRwgO14s
    /GmCnKokO7yaxwW+zQXaodvXzMoGPhdebJed3ZkmsPBTYhMSv885jCWnZFNJGrruMxcGvE
    ym4IxaZRP/J1QhjQ2ilhAhv3vrbHfY0+RjJSfUj5+j7wjBVVPnnRQoqaK0CiISENmqQsCP
    f8fJLP9xXAWZUUBoXssoDsA7iGtvd6vVt3CsMdkmxTZGIyd2yZqjBF6yr61qrrmpqEBjEN
    C2jvrrbKENjI/t7rmcVrtS3r5dQtiRBz3lUFJkz51UzYHqgOO5AOMRk2GEMR0n6+9onjua
    QEEXbwdHD/yaOKgk57JKVI8GwvGZDMvOKBRw/la3maDVUgHeKM/puMbAQjqTHNtSelaq7B
    HxO30pAqy8docJKsqlw14HSsRamXUGrm4JF2dQfAnTElod/TjCtjlZVWSzG2pNDxgQHsi+
    TB+oIQLGkSHeiGU3bjTFuW3lz3qC+sjYY/jeoql84tiMFq4ZzZPWSc4VdHQA
X-ME-Proxy: <xmx:PI02axvJz3j1q3lbFo0BWDRLEkhDZaBqmvrhQHsydcurdh4orAX8FQ>
    <xmx:PI02a2IbsWENtK2mrLs3Yr4n8Im72KYsFJ9BLhA5tb7tZxaCokcRPQ>
    <xmx:PI02axO2zyHFSebwHEx3kEMmsbPx-W9Fxd8oMuyLYwtTSFNSfLxa5Q>
    <xmx:PI02axVwp7K_3wqoGQqCHutR4Fha6lQh-v22umx9KbQ5n3W4M0DQfA>
    <xmx:PI02a-OHcEs-eRQ3-_r52w98XpWNpvOdFjE4bfrQzR9dSUnbpmX7Q5Fv>
Feedback-ID: iccec46d4:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 12:13:31 -0500 (EST)
From: Anisse Astier <anisse@astier.eu>
To: Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Sebastian Reichel <sre@kernel.org>
Cc: Satya Benson <satya@benson.earth>,
	Anisse Astier <anisse@astier.eu>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2] power: supply: macsmc-power: fix unit of charge counter
Date: Thu, 31 Dec 2026 18:13:24 +0100
Message-ID: <20261231171324.9615-1-anisse@astier.eu>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231144217.67479-1-anisse@astier.eu>
References: <20261231144217.67479-1-anisse@astier.eu>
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

This unit seems to be in mA*s and not uAh, as it should be in kernel
uapi.

This can be seen easily with a simple test:

    cat /sys/class/power_supply/macsmc-battery/{capacity,charge_counter}

With 70 minutes of discharge (sleeping, mostly), I lose about 2% of
battery capacity, and charge_counter reduces by "333170"; if it were
uAh, it would mean I have a ~16Ah battery, while the current charge_full
of my battery is 4.2Ah. As mA*s, I get an estimated battery size of
4.6Ah instead (FYI: design size 5.1 Ah according to charge_full_design).

On a charge cycle of 10 minutes, I see capacity increasing by 10% and
"charge_counter" by "1591643"; and I get the same result: ~15.9Ah
battery as uAh, and ~4.4Ah as mA*s.

After this patch, the reported unit is now coherent with document kernel
uapi.

Signed-off-by: Anisse Astier <anisse@astier.eu>
---
You know how it goes. Send PATCH, immediately notice typos. Sorry for
the spam, and happy new year.

Changes since v1:
    - fixed typos in commit message
    - rewrite mA/s -> mA*s

 drivers/power/supply/macsmc-power.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/macsmc-power.c b/drivers/power/supply/macsmc-power.c
index ad2c4dea0334..d97adc89c686 100644
--- a/drivers/power/supply/macsmc-power.c
+++ b/drivers/power/supply/macsmc-power.c
@@ -442,7 +442,7 @@ static int macsmc_battery_get_property(struct power_supply *psy,
 		break;
 	case POWER_SUPPLY_PROP_CHARGE_COUNTER:
 		ret = apple_smc_read_s64(power->smc, SMC_KEY(BAAC), &vs64);
-		val->intval = vs64;
+		val->intval = vs64 * 5 / 18; /* mA*s to uAh */
 		break;
 	case POWER_SUPPLY_PROP_CYCLE_COUNT:
 		ret = apple_smc_read_u16(power->smc, SMC_KEY(B0CT), &vu16);
-- 
2.98.0

