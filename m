Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903838;
	b=gw1kWJwTiE0Gv7oiK3Q73drErSg4bXXcuGgN1LxleHsmMcyGFem10djvEGMwGPrMO5PB
	 9Yr5FugRD6LVDmTiwh0cLqo8MlsGykTuxz8zU/4T08GJpZCbTvd9dIiFhTBK5spKKYc9/
	 idKxeIutWBqhhOjY92DbaSlXYXG1rrpyUQlMCfP1dG0SDZQ3hTLW14fJLiSdE0hykv1s6
	 3lSHdGMIxeFUbwBe1wmtqCBFb6+6XROoVpLN2FeRLfRAdWfJo53IHxzdHkW1fuWcHB5Tj
	 i02sdqutoxxfhnJc67rI7L4AIU0weNRkzh2arZw7mdnmCqV/XVRJSyGnl8MLtZ229pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903838;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=qcaciMsiwktDmnLMb/Z6TpjLwgTn5SODIfjxQRWU11U=;
	b=m4EkaSI/fNqRCToBUO7fCdc26qDFO9exA9E0M7bMDj+RLI35z35d0SnH4OeHbewmOCBR
	 mARkWzziRkVnHZxODtRuhjSp56HJJQblYfe9KQwSPV142WOycMZu2f5jcYxrJOnDpS8sM
	 e1jFYmBqzBFdTG6J7xe82EL8d3Kk4WDqxp+N2heW79TVRwycZnAHDRi2dWFAB0TZtmh8s
	 LgNedvperULVRfEbcFsgOO1OmIPFq0+vjcpYlhrYigCNucKDu0xwE31hkgw8cWRzG7F4d
	 U2IupvTkjwGfPqzfXbxROtjDjc6ATZKwH04+yKaIcY5xmVUGmnD6vH8sHanUj4iyYSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QSvmGL0j;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=KbWv9BqQ;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24552606A6A9
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24552606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QSvmGL0j;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=KbWv9BqQ
Date: Thu, 10 Dec 2026 11:57:15 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903836;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qcaciMsiwktDmnLMb/Z6TpjLwgTn5SODIfjxQRWU11U=;
	b=QSvmGL0jbx4dC1xPFPYNIRvC3oY6IbG1l+CAVAr3IqFo8saR0A8Xu7SlQJfpIzs5D9ixLz
	WDgDkaWduFQZVZtA/NxafLTxjvS59HLQMJZDXVMefizbsb5IThPcsN7fP4Ka2zdHKzu5SA
	/lWc91+kNZ3uZp9IfewCukbiSVaij17VG65GVkF9cKHP19+4y/amUtsLuse28j7bsTc+st
	/gHToi/bqEnr8vg1dh0d8V4k029tYm5cBfB21z09GSYJckwk1+FHCTvkOOK1+qXDnOzlN2
	bNLdXGHjFUuCbqDWyINtgOokXBApKQlDa+nVfIZU2VBIU5GiU4KM/ImYRoof1w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903836;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qcaciMsiwktDmnLMb/Z6TpjLwgTn5SODIfjxQRWU11U=;
	b=KbWv9BqQz0INZwh8D52KFTbFbGJ4/n6yvWHFcJ1HHX/v8u+5x0/cYPdaf14dxJUOl38Z3E
	Cuo9ZtF3zXONmTAQ==
From: "thermal-bot for Ilia Snezhkov" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/mediatek/lvts: Fix
 32-bit overflow in lvts_temp_to_raw_mt7988()
Cc: Ilia Snezhkov <iasnezhkov@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261203021956.43607-3-iasnezhkov@gmail.com>
References: <20261203021956.43607-3-iasnezhkov@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690383520.2286038.9226321178866420912.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     0f5d0a2bd5f903b564d61058fa3c97f3857604f8
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//0f5d0a2bd5f903b564d61058fa3c97f3857604f8
Author:        Ilia Snezhkov <iasnezhkov@gmail.com>
AuthorDate:    Thu, 03 Dec 2026 02:19:58=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 16:39:38 +01:00

thermal/drivers/mediatek/lvts: Fix 32-bit overflow in lvts_temp_to_raw_mt7988=
()

lvts_temp_to_raw_mt7988() subtracts two 32-bit ints before casting to
s64, shifts left by 14 bits, and truncates the shifted numerator to
u32 before calling div_s64().

Whenever golden_temp_offset - temperature >=3D 262144, the shifted value
exceeds U32_MAX and wraps modulo 2^32, producing a small raw value
that represents a much higher temperature than requested. With
LVTS_COEFF_B_MT8195 (250460), this happens for any temperature <=3D
13316 mC at the default golden_temp of 50 (golden_temp_offset =3D 275460)
and up to 18816 mC at golden_temp =3D 61 (just below
LVTS_GOLDEN_TEMP_MAX =3D 62). In addition, temperatures at or above
golden_temp_offset produce a negative difference, which causes a
negative left shift and unsigned wraparound.

Promote golden_temp_offset to s64 before subtracting, return 0 early
when the difference is non-positive, and pass the s64 shifted value
directly to div_s64().

Fixes: f5f633b18234 ("thermal/drivers/mediatek: Add the Low Voltage Thermal S=
ensor driver")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261203021956.43607-3-iasnezhkov@gmail.com
---
 drivers/thermal/mediatek/lvts_thermal.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/thermal/mediatek/lvts_thermal.c b/drivers/thermal/mediat=
ek/lvts_thermal.c
index e034c6c..6d39025 100644
--- a/drivers/thermal/mediatek/lvts_thermal.c
+++ b/drivers/thermal/mediatek/lvts_thermal.c
@@ -322,11 +322,12 @@ static int lvts_raw_to_temp_mt7988(u32 raw_temp, int te=
mp_factor)
=20
 static u32 lvts_temp_to_raw_mt7988(int temperature, int temp_factor)
 {
-	u32 raw_temp =3D ((s64)(golden_temp_offset - temperature)) << 14;
+	s64 diff =3D (s64)golden_temp_offset - temperature;
=20
-	raw_temp =3D div_s64(raw_temp, -temp_factor);
+	if (diff <=3D 0)
+		return 0;
=20
-	return raw_temp;
+	return div_s64(diff << 14, -temp_factor);
 }
=20
 static u32 lvts_temp_to_raw_mt8196(int temperature, int temp_factor)
