Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918424;
	b=gMRch4Z/ou4t999wS95xayLLZvcaduRHldszDnVSiFfJMQC+j34YOzb3HEw2pvqWxhYE
	 bzv2n1BVR+vQdc3bLqEvguhm/a0/OEh3MfbsPs8jipe+9Cl7D3uMj7cINwoyHaTRkWtbj
	 yda3+IPJx2Ly/XwfFjGF/MLf8mhfdlgL3hIIWnXxq7hNLPjBSfz+OO+gsb5PJIWA5Otfm
	 lCMxcJSW/SEjBrmzmPcX2WoYcqJGOtXX2UhQGF4cIxveOf2VmPFkj0s7IP8+v5HTSvBrX
	 EvnbMjmx2A6xO4dhpVTLUs5WEDXi6hdWi96MoWpA/fNXXrfZ+0o2AuDf5IL4ZVH3qxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918424;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=ttliyXouLNTlv7AWrRQhTqPn9LzzEEM85h62GYKzhoQ=;
	b=kvI7T2PT35ZMHWVzWeIH+n86/lVDlfOl1xSiKBu5jPkKP6CAdPLZk/tjmkxOGthTzud/
	 2EXoFWdU8Ucgj4g23c0L6kyEMwafynqIv/g7YU+mtlb9KjooO5w9bSRBDqj5Q68mcUXpW
	 BJG2ALazH9uHgm00cxTnUObHK0Zj1oVLOC22xGDl/8/waXk2uFg8jaqc7B8fWxk+w8+u/
	 RelxDI9hKuoNRWJR9f8XgcJdLn0iFc91OC5Mm2Bg2ND9iBo2U7TsY29DcOAgnixClQ18m
	 H0XqqEvtODze/VCIY6NJffRBgv8OujLTVZfQs109y8BLu9Pe9zKoIhjtXUgxyMp/+ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="0b5V/Cqa";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="X8hW/h99";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDDF606A697
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEDDF606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0b5V/Cqa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=X8hW/h99
Date: Thu, 10 Dec 2026 16:00:14 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918417;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ttliyXouLNTlv7AWrRQhTqPn9LzzEEM85h62GYKzhoQ=;
	b=0b5V/CqagtBF2oLI/Dpjb2ei1FUUUUZjZA+qgjoYNTsu2vbOABy6Tkn9XzgvOBJ82FpJfw
	0GLkwfUfmoDu7kE7OKTqGp8JHdTTpp8cFM/ZxP2yFXL5/skQSFXWhl6NB33seRt9j+/72x
	wfH7kw4i+rutq+cJ2xPubQcaKe7wl3HeL26QtXwsyidnx27/QrlrjuFl7+NTztdV3+gEME
	w8/AdSLlodRTmjr+KFPfxkrVt/TZ3AIKLFUoSPL4RuvtzMY0cb9/jhTAmp6q2NTKS7Sojg
	XmVprIbSlIMjHmBduugbeTzCdm/NiSx6pZyTqohDSI7rwkyGnSdoYV/+gg9qJw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918417;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ttliyXouLNTlv7AWrRQhTqPn9LzzEEM85h62GYKzhoQ=;
	b=X8hW/h996hFWF5x/r3pfYwMhhlrjl5XVu1T+PCDK3869RlfjSnQ4DAT+AVjw3hoAjFeSbT
	l06m8fA+g2h7QECA==
From: "thermal-bot for Maciej Wieczor-Retman" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: namespace: Fix possible
 underflow and NULL pointer dereference
Cc: "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C06aed38d0201b7ff7c088058e7b1625660279327=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C06aed38d0201b7ff7c088058e7b1625660279327=2E17951943?=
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
Message-ID: <179691841499.3153827.1978587690688779280.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     9d72a1b6fca265f402aafc6219e619aef620026f
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//9d72a1b6fca265f402aafc6219e619aef620026f
Author:        Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:40 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:58 +01:00

ACPICA: namespace: Fix possible underflow and NULL pointer dereference

AcpiPsGetNextNamestring modifies ParserState.Aml. Since it can take on
the AmlEnd value, further instruction that do Aml++ can cause underflows
on pointer arithmetic that's done to calculate AmlLength. Also the
return value can be NULL which is not checked currently.

Verify that return value is not NULL and check if ParserState.Aml can be
incremented safely.

Link: https://github.com/acpica/acpica/commit/ff5efd5d4ee3
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/06aed38d0201b7ff7c088058e7b1625660279327.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/nsxfname.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/acpi/acpica/nsxfname.c b/drivers/acpi/acpica/nsxfname.c
index fcd9494..c046613 100644
--- a/drivers/acpi/acpica/nsxfname.c
+++ b/drivers/acpi/acpica/nsxfname.c
@@ -519,6 +519,14 @@ acpi_status acpi_install_method(u8 *buffer)
 	}
 	path =3D acpi_ps_get_next_namestring(&parser_state);
=20
+	/*
+	 * Path can be NULL, and Aml can be pkg_end which combined with the Aml++
+	 * a few lines below will cause aml_length to underflow.
+	 */
+	if (!path || (parser_state.aml >=3D parser_state.pkg_end)) {
+		return (AE_AML_PACKAGE_LIMIT);
+	}
+
 	method_flags =3D *parser_state.aml++;
 	aml_start =3D parser_state.aml;
 	aml_length =3D (u32)ACPI_PTR_DIFF(parser_state.pkg_end, aml_start);
