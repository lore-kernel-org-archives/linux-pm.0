Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918413;
	b=MjvYXS706cLtWjlpkOlv1HMRNxFHk8v//zwbHtCzTr5/G6BgkFICZUnRJFYwgc6cx4Fj
	 pMuMhGN8DA9dhAR6o7XXbRIPPzZ0g4tG6z9WYSHRDtlQcn48ESetopcSeKfmW1aQmPHFn
	 63sE6FQOUkmcipjjpdJqI9BaXqGvjqJ/fUgGnm1KydZdRvldGTyETQtqpLcWUCE4XIJWR
	 KDeW1mVueE11nSxnopXOkFwZFkavvWSF4wuJ4gIlhGJirjWF1+i6Bv//gn8HDzgP+vJiP
	 LfhaqbNiSFbhBmwYI104+eeGwcyp8uCUOZB76RRa4Bh5LuInHBZCNTB3eAlAly6KNBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918413;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=wUlAvLHUs9rpr1PUlBw34iKxxu2jz9/WBn6IIo+A2/Y=;
	b=bYABYmrYh3dxQ4m9A/sR1G3LRWjLmXgXQI5fcSXiI8lyzgbk+p148TOX05NT44Ltmfmn
	 egTevC1f4VFlduHUhTs/yIclykJJu4YPcPfTXVJuCZvDUIm0FRVNiwywMrl1D+bz9zfYt
	 zs8dUjQeopbiazWh42JpnSbLSj/ji/gHOB4O4bAIKP/OBVWJfDnOT+/fiWAkE2fp5cS+w
	 Gzm9+RRZ5KqVeLxGYUxhX7MeJ9WxTZXqfIaid5UdzkeEjZk3KI0tHRS6CFUEZcxUv4zbg
	 CxTe5lxiiDF05gpLc+++SFSB0+tkE4EXhGkpdYsraanlqKfEYAOdDU8zUY/OSYXoj/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=25uECt1G;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="2jOf/BNm";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5524F606A6A0
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5524F606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=25uECt1G;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2jOf/BNm
Date: Thu, 10 Dec 2026 16:00:09 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918411;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wUlAvLHUs9rpr1PUlBw34iKxxu2jz9/WBn6IIo+A2/Y=;
	b=25uECt1GVHGDO9aVRnCcvUelohkBjyqbXd5s0of0aHxnCY7al59jyUE79Q9LOZO+STIfVi
	w3iy7GU2jXjjseA7ZUPy5vRnRb2I7TCrsF3ylbRU6gN//VoPSVC2cK3UNuyqkKJwvjwL/k
	zgeDesaC/iA8seiedd1huC/jQ8vkK7RCVyATWmQsrXamdnX6t9B9p+nmFMxOSV+HO+SjUS
	YUBOtuea0d5cZYSp5TEL9IOiSif2e2H8/9vprj3DAP4yfyZrYoSn0w+Y1esS7hKGtqS20q
	vnMDx6MHaijlh6jnJz/HRuXhO23Wr3QpXoEYE9xp8FGRAA8T7tU6HOgUh7atzw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918411;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wUlAvLHUs9rpr1PUlBw34iKxxu2jz9/WBn6IIo+A2/Y=;
	b=2jOf/BNm3zE67y4y51gFxNgaORvQ62gWXLWCOT9oRj0+QeFSi42QSdZta+8AmksYGTdbxL
	Ihh1Gm/8eilhGPCw==
From: "thermal-bot for Pawel Chmielewski" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject:
 [thermal: thermal/linux-next] ACPICA: ACPI 6.5 Add support for the MISC table
Cc: Pawel Chmielewski <pawel.chmielewski@intel.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3Ce9cc7ab5219926220c7af1e968548bb033366f00=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3Ce9cc7ab5219926220c7af1e968548bb033366f00=2E17951943?=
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
Message-ID: <179691840944.3153827.10533039998787178649.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     186848ba8a9465abc1239be8e6b8ed8a159992d6
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//186848ba8a9465abc1239be8e6b8ed8a159992d6
Author:        Pawel Chmielewski <pawel.chmielewski@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:43 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:58 +01:00

ACPICA: ACPI 6.5 Add support for the MISC table

ACPI 6.5 Introduces MISC table and the definition for Miscellaneous GUIDed
Table Entries. This commit adds support for this table, specifically in
compiler, disassembler and template generator.
Refer to section 5.2.33. "Miscellaneous GUIDed Table Entries" of ACPI
6.5 specification for further information.

Link: https://github.com/acpica/acpica/commit/727cd62d95fc
Link: https://github.com/open-acpica/acpica/pull/1199
Signed-off-by: Pawel Chmielewski <pawel.chmielewski@intel.com>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/e9cc7ab5219926220c7af1e968548bb033366f00.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 include/acpi/actbl2.h | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/include/acpi/actbl2.h b/include/acpi/actbl2.h
index dbfea7c..3f6e093 100644
--- a/include/acpi/actbl2.h
+++ b/include/acpi/actbl2.h
@@ -38,6 +38,7 @@
 #define ACPI_SIG_MADT           "APIC"	/* Multiple APIC Description Table */
 #define ACPI_SIG_MCFG           "MCFG"	/* PCI Memory Mapped Configuration ta=
ble */
 #define ACPI_SIG_MCHI           "MCHI"	/* Management Controller Host Interfa=
ce table */
+#define ACPI_SIG_MISC           "MISC"	/* Miscellaneous GUIDed Table */
 #define ACPI_SIG_MPAM           "MPAM"	/* Memory System Resource Partitionin=
g and Monitoring Table */
 #define ACPI_SIG_MPST           "MPST"	/* Memory Power State Table */
 #define ACPI_SIG_MRRM           "MRRM"	/* Memory Range and Region Mapping ta=
ble */
@@ -1878,6 +1879,35 @@ struct acpi_table_mchi {
=20
 /***************************************************************************=
****
  *
+ * MISC - Miscellaneous GUIDed Table
+ *
+ * Conforms to section "Miscellaneous GUIDed Table Entries" of ACPI
+ * Specification v6.5
+ *
+ ***************************************************************************=
***/
+
+struct acpi_misc_guid_entry {
+	u8 entry_guid[16];
+	u32 entry_length;
+	u32 revision;
+	char producer_id[ACPI_NAMESEG_SIZE] ACPI_NONSTRING; /* ACPI Vendor ID */
+	u8 data[];
+};
+
+/* Minimum length of a MISC entry (the header fields, without any Data) */
+
+#define ACPI_MISC_MIN_ENTRY_LENGTH 28
+
+struct acpi_table_misc {
+	struct acpi_table_header header; /* Common ACPI table header */
+	/*
+	 * Immediately followed by one or more variable-length entries:
+	 * struct acpi_misc_guid_entry Entries[];
+	 */
+};
+
+/***************************************************************************=
****
+ *
  * MPAM - Memory System Resource Partitioning and Monitoring
  *
  * Conforms to "ACPI for Memory System Resource Partitioning and Monitoring =
2.0"
