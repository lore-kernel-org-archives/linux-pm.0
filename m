Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918446;
	b=YxrLfPv7vCViFO7H+gSPoiCf6E+XXa8KAs0vMQkbo9AOfoV2ehcK9+JzLPeh8PgA+XTm
	 NBvsUwmJsoPWV0OAF/ueJVDt+d8TRa09GzjxCkrM/ovVQZCa4Oqb1k2eZzlUf3J2TsX1k
	 2Vc+Bt4jSr2/U7A4/h7v7T6fB9kl7fJIt747I7veTQhCBIa2e3yTsHigJA/wKZ429MqjE
	 db2FNUE8NAa5dWEXtZgtmTVELGwEan0Tg4Aqcb/28XjhTwU5L1apJ29dDGlvYwzl+TdWt
	 hvvkRNihl6UsP5Jigzf4N04Siamp/rHWpT0W+WMOlmE0sLDvnT9MqrwpS9vVOPd8MVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918446;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=whcYvMy6YzD3hREt7Fn4pKinr/009X9nZAe4LvLXfg0=;
	b=J+9IuLTq9f2hWWRx0nyBK9No4aCT5O1grYTekotH3SJiyQ3M5VZzBFjUntSF1HLAwkku
	 9MlTVCx137UDvmqSs8r98lYwvY/ACr9lcHo5XUZ6l68e70CoFdxDRAkeP6vpuhKUuVKoC
	 62MNeLFYc/PIYwLQUU6qSc7oS2wzZBlSxce1pAS1Nf48PMvRD6Z4BkyQnNtCmLdaEKEhl
	 mOoaL1Vvg7OeLJAg6jVOz8dYRTQIccfqLQRDhyuUKZJ0plAZIBlnul4Ol4dlmlAQZbCOQ
	 4X9h0iSyJbRm5jLzIEeljdc5MfKb2sVHPfXzdimSt8OnBh/BLAPkH84zL3cjUZ992ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ApFtBriJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="e/5cTVGL";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B052606A329
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B052606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ApFtBriJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=e/5cTVGL
Date: Thu, 10 Dec 2026 16:00:42 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918444;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=whcYvMy6YzD3hREt7Fn4pKinr/009X9nZAe4LvLXfg0=;
	b=ApFtBriJom1zkwiXO6oPf/BiUVA6gl2dpxmReHV1S2JdlARJJnxG0rowoUfQRapGAdVzoX
	kcv7CdzGC0/pV++sYfaNAC8IwVgt9uw0QS2IHS3jHe8ZLWibQWFWOL6tP0q1U3EEbQ+px2
	+BdwYuurASi3BKX7zLSongApE1KZE8ChiLbhxb/ooXd/1+ccx2oi4JfO05pJXgTHER06DC
	9k459iGAiraY0ZKzgogJ2OEFth91nmdgg4uhF9ljOu1IoyRl5f1s2Wjk6GLsr50voVmlz7
	GMjqxry9j6qcyCdbQGj0RVf7VE0CDKmDBYfFsdjFabfqtJgtQhJUHdtTF1sFOA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918444;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=whcYvMy6YzD3hREt7Fn4pKinr/009X9nZAe4LvLXfg0=;
	b=e/5cTVGLQu41bSwJaSmfgYOdeOVFrhfvxbR/Q6mqtJkRHyLBCgI3HLfncoD3R9BllvG2hJ
	qCJvHTfjGwIuN7BQ==
From: "thermal-bot for Dave Jiang" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: CEDT: RDPAS: Add missing
 reserved field in RDPAS structure
Cc: Dave Jiang <dave.jiang@intel.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3Cfa4dcd0bbc16ff6e9d7470c38d68f968bfb91004=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3Cfa4dcd0bbc16ff6e9d7470c38d68f968bfb91004=2E17951943?=
 =?utf-8?q?29=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691844208.3153827.1515192025784847537.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     b547e162e67e8010e1d62d9c5c217ac978ba6294
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//b547e162e67e8010e1d62d9c5c217ac978ba6294
Author:        Dave Jiang <dave.jiang@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:26 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:56 +01:00

ACPICA: CEDT: RDPAS: Add missing reserved field in RDPAS structure

Add the missing 3 reserved bytes at the end of the RDPAS structure.

Link: https://github.com/acpica/acpica/commit/88d82d3ae53e
Signed-off-by: Dave Jiang <dave.jiang@intel.com>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/fa4dcd0bbc16ff6e9d7470c38d68f968bfb91004.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 include/acpi/actbl1.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/acpi/actbl1.h b/include/acpi/actbl1.h
index 73ebc08..5b4207a 100644
--- a/include/acpi/actbl1.h
+++ b/include/acpi/actbl1.h
@@ -590,6 +590,7 @@ struct acpi_cedt_rdpas {
 	u16 bdf;
 	u8 protocol;
 	u64 address;
+	u8 reserved[3];
 };
=20
 /* Masks for bdf field above */
