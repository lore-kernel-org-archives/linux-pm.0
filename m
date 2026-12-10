Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918423;
	b=ERw5JDoUKOxvmq8KFRBBTfBzauzwEfJiPEX5GQNRJNy4YajmVZtjEPWNb2T4wxf6NKXt
	 PmLtO5lsxv6o/eMzlG1BAWBmaBfI84QRNugJFjW6RyNwRWwr8/k427l9IM/BSReQ7V7W8
	 FYehEnq4prn9El0zYKhnTLZfRn27ONd43iq9OQfWkmyqPmsyCE+F0BAqTM9Q1RHhKq2lu
	 /hLYmQbyeR7Y5WHwL3miIlyjr0vgNQLeXbjNCcOuXYk3/YnbbSmLEYHdlz+bS7JFCUadR
	 pc+pCur6Tk0iuvfVi3pO4Xi46W/7MFt2G0lKKNzlQA7e4ry2PhNEGJmdFPy8krTaHZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918423;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=oWsZY08wZcHrp4VWGPWgbCcLHjSxzLIpJ1QhxhuyTbQ=;
	b=l7qlkuHIslmdEmAlumUNVGkz/iulwvj8Wa7dAs3vwP/7ZFROZ5/ljZ3ZxjpN0OKr2JAy
	 Z/4n6YXBY4j5TjzoPsB4b7370D4PcR1mEdjpibj5LjDF1KVJDhRXXzCG/1lDZBLUIQ3dr
	 5zDbk7aI6ubQIKCOtNBqX4DLvn8Pwp93eUS/dkfdUc/7hLZbVxlkwH9MQ2WHDkGHuGjKA
	 DV/D2xlgipKcPJrz9LUdEM1PEqQRyoyEFFTd641BVEHdOiWRVZFkxdy7+b7TDLPPB+92Z
	 osgwopL5bS0IKVT3mvK6X8rs+M2daEEzBJ4CT5xQ2GDwXodgXgIbvfn2+CM00DRhI/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=IHp351eZ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Fgl4Fe2c;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C26606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=IHp351eZ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Fgl4Fe2c
Date: Thu, 10 Dec 2026 16:00:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918419;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oWsZY08wZcHrp4VWGPWgbCcLHjSxzLIpJ1QhxhuyTbQ=;
	b=IHp351eZlULhFsgTAv2h3M4Hd8KhZbdnJ2CwMVMxeN4KcF6NbbI3gaQlMktcbMs/Yw/IoY
	BKzKQCGc+GEGIjCDja9bzVGXRJTk6j0hQIOgLO9FOCus/gQqC6tg5ejCzIFcry0UCmWnYT
	iMIdUVH/+SnUxUY9d1J5Lx0/PAcajkNRXaLnEOxfhBJQ8NiVD53zJ0+n9fsGdAmOLT8Okc
	b/jRGpc+XIysDf6eJqQjZNGVJD2mjii23Q+naq+i7a2G8dieRue681IW61UzRtWQeYg0y2
	3ZbD07GpzP/pgiQ0PH6NLxsd6+Mtg5p73t40Glp1UZBQxKXVBv1U94TMynuJ7Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918419;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oWsZY08wZcHrp4VWGPWgbCcLHjSxzLIpJ1QhxhuyTbQ=;
	b=Fgl4Fe2cVwtbaxTdHxJJzp1zvFwhU+69h0TF8xSsttlWNes/uxcOMgsmLTFy6DD7FgFaWH
	iEkICfLJjCY7MuCA==
From: "thermal-bot for Maciej Wieczor-Retman" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: compiler: Add _Ixx GPE object
Cc: "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C88365e5ab7928740a1b8ce6369e7b6f44102e869=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C88365e5ab7928740a1b8ce6369e7b6f44102e869=2E17951943?=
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
Message-ID: <179691841680.3153827.2605653791587886106.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     639c7f47d605994eaa695294a0df47907e2bfb89
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//639c7f47d605994eaa695294a0df47907e2bfb89
Author:        Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:39 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:58 +01:00

ACPICA: compiler: Add _Ixx GPE object

ACPI 6.6 specification, chapter 5.6.4.3 mentions an _Ixx object (where
xx is a two-digit hexadecimal number) which presence indicates that the
corresponding GPE is enabled in the low power S0 idle state.

Add a new reserved name type to symbolize an object. Since the
specification mentions that just the presence of the object is required,
any one of Name(), Method(), Device(), etc. with the _Ixx name should be
a valid indication.

Update comments and the disassembler path.

Link: https://github.com/acpica/acpica/commit/7bf643309c2f
Link: https://github.com/open-acpica/acpica/pull/1223
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/88365e5ab7928740a1b8ce6369e7b6f44102e869.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/acpredef.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/acpi/acpica/acpredef.h b/drivers/acpi/acpica/acpredef.h
index 2208dc7..be44194 100644
--- a/drivers/acpi/acpica/acpredef.h
+++ b/drivers/acpi/acpica/acpredef.h
@@ -152,6 +152,7 @@ enum acpi_return_package_types {
  *              _Qxx EC methods
  *              _T_x compiler temporary variables
  *              _Wxx wake events
+ *              _Ixx indicator for GPEs in low power S0 idle state
  *
  *      2) Predefined names that never actually exist within the AML code:
  *              Predefined resource descriptor field names
