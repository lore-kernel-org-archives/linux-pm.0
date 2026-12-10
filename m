Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903918;
	b=AiOAb7SAYzHMq2Briy57NyMRZ2Z8RsI2OzzG5frQ8UxGoe5YA1swsCAu/KkmrAg3FqHH
	 1yWu/7arhjp7pC9LcovHl196E5aZB3AoGXUDlgVUJgEUYmkVTr37QuKkWQFxE1yXDEGbk
	 miawcRnxpulIy/gueTsWx0sZ5e9wMiy40mw2CyJN1KGxLw0YcWp/1mg1r4m2hMPkC4slV
	 QA/tn9tZxH0dy1Ei4SijPV9LhGjedq6JdO4UF0Wmvh3g+hiD9B9Oyf+mXFm1fa234wU2t
	 jTo/uDS56W2M5W0CIBeLL4HVfM2ePvNkTLNrkWDvGhpnwn5Ggb/K3S1Pz/+9DK12HRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903918;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=3YheMq4NechwmiXcACQMcVIAhbQnwJaxAD+gpbKoKnM=;
	b=tgRiPGa8zDc++umrYEUHT7zxUMCN+WRKC1elsOrdPtf9MGUuACvQSB2pA3TOOSmwCXVf
	 ZTIm35sLgVFv+qWz2DLGK1uRQXun21AqS5MmzETI0Vj6pGWyrwzWt3AdLv/pfgU/RglYq
	 9IzQrCHUFh1YNr1op7Q3nPECk/o15/LjksY/QpqaLVUoJeN88I+Z3B2ElQxyQePHuWU/W
	 wugVS56imIEweQhToJJwiqjqIcAhDsPyzLatTu6lTLT1yrOkZ0ZrYB54clpe+2kCUkA7U
	 6G6a7lMPp4nhfKI57sj7t9sB4HVp97tAg9HAGcc0jlA9LCrZizpQnBbLC4zKDcQ1tpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3MGwAPBF;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=8wi3UYAv;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F004D606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F004D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3MGwAPBF;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=8wi3UYAv
Date: Thu, 10 Dec 2026 11:58:34 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903916;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3YheMq4NechwmiXcACQMcVIAhbQnwJaxAD+gpbKoKnM=;
	b=3MGwAPBFaLvPSc+RYhAKpvqE4xfOXI+SmZx1m7kFx62ZKsIBMYNCpCcany7yiREL6pDpwP
	StQHdM0Z+rAuIisSBfGex6Kt+bihVrDZKNkQo79Rx+G0AnioTk6YqAUmUtWlugBOKCsZwl
	++hxQ6VAV8OGJfcb4BjnLXRdP5bx6kOfy7O1gO65enzelA03x6PxKu9isp6R/F4ZNBrI+E
	dXYRiDc9WOwE//wASR4xwOQG94EeCtZdulFh+eTiBdR9Nm+3eOWBFLuuSFTJsGlBa/tFUf
	zAvEjw5lUw1LKh/kaAbvuVaeKYyPvNPopg2Uq52zsz9M/a9ONnGEVi3aLMWggQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903916;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3YheMq4NechwmiXcACQMcVIAhbQnwJaxAD+gpbKoKnM=;
	b=8wi3UYAv2Ig4GlRatNSmlz+OTq6I9kzI2RzQS+uYvkAbLcYsA58w2TjyeRV3o3Of7ZZbOx
	tBm41x6aqrbZaeCw==
From: "thermal-bot for Guanghui Feng" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPI: FPDT: Fix ioremap leak in
 fpdt_process_subtable() error path
Cc: Guanghui Feng <guanghuifeng@linux.alibaba.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261203122817.2151291-1-guanghuifeng@linux.alibaba.com>
References: <20261203122817.2151291-1-guanghuifeng@linux.alibaba.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690391495.2286038.7115804835481311320.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     cddc532a0fedfa0b93d8c50e94b9c61870d914cc
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//cddc532a0fedfa0b93d8c50e94b9c61870d914cc
Author:        Guanghui Feng <guanghuifeng@linux.alibaba.com>
AuthorDate:    Thu, 03 Dec 2026 20:28:17 +08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 19:43:44 +01:00

ACPI: FPDT: Fix ioremap leak in fpdt_process_subtable() error path

fpdt_process_subtable() maps the entire FPDT subtable with
acpi_os_map_memory() in order to walk the records it contains and to
hand the mapping over to the FBPT/S3PT sysfs binary attributes
afterwards.

Every error exit from the record walking loop jumps to the err label,
which only removes the sysfs attributes and groups created so far and
never drops that mapping.  All of the error paths are taken before the
mapping is stored in bin_attr_*.private, so it is still owned by
fpdt_process_subtable() alone at that point and leaks, wasting kernel
address space on every boot of a system with a malformed FPDT.

Fix this by releasing the mapping in the error path, after the sysfs
attributes and groups that may point into it have been removed.  The
mapping is published in bin_attr_*.private only once the whole record
list has been walked successfully, so it can never be equal to a
pointer stored there when the error path is reached and no double
unmap is possible.

The success path is intentionally left untouched: it keeps the mapping
alive for the sysfs binary attributes by design.

Fixes: d1eb86e59be0 ("ACPI: tables: introduce support for FPDT table")
Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
[ rjw: Corrected the Fixes: tag ]
Link: https://patch.msgid.link/20261203122817.2151291-1-guanghuifeng@linux.al=
ibaba.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpi_fpdt.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/acpi/acpi_fpdt.c b/drivers/acpi/acpi_fpdt.c
index 79191ed..f7d3e42 100644
--- a/drivers/acpi/acpi_fpdt.c
+++ b/drivers/acpi/acpi_fpdt.c
@@ -321,6 +321,14 @@ err:
 	if (record_resume)
 		sysfs_remove_group(fpdt_kobj, &resume_attr_group);
=20
+	/*
+	 * The subtable mapping is handed over to the sysfs binary attributes
+	 * only after all the records have been walked successfully, so it is
+	 * still owned by this function here.  Drop it once the attributes
+	 * that may point into it are gone.
+	 */
+	acpi_os_unmap_memory(subtable_header, length);
+
 	return result;
 }
=20
