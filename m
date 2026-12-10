Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918429;
	b=GXETxag0rbU5TGImoAT3smvKFlqxwYHi71AJqrsWfGlMa2tCjS1sZPSj0iuR7ZrXFCop
	 a/wNx+U96Q/pxYMojNOMdMILltKuaFH9KQhr0I39dLJYKDcM2/9htyIwI5Ld7xA7hSZ/y
	 al9zc6/sXQiZcFNGCfNhq3KMGQnAbww/apYGxhg4ccqOhjTlHo5RgvwsYnscC4kWqOwaL
	 RfRpMcUqKbSi8gSxO4HquulY+tKrudL68J2qjjbBiRcWbu8OLI89DT/+GWYVMXDEK+LfZ
	 /MiRPuuFVWSvVebuUsY5aGMW4uJqIpPFYKtks0OosnATvt6+uaRtcuRAK02pW3DZNYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918429;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=ZOAHqEnzUBnR+W+8kZmPfQB6dwrKNvX4d38VTItWSMI=;
	b=GhKKOfqufBtxLqbC9aI424EbCl7VOvfP0W7I9Wf3RHHJXTueKDPf9Iscg71CH8wBV1+t
	 1y2DolJjXDE+ZEdkRRasr5HVWJ4NihIxwUSX6K+S3xca4fxrkipkyzFRfYaDaiXWpPe2K
	 luk5qxH5mCfsOiaZOv5ErbUTu3OVxzOvnibi2O1ExwIQPrZTUa1o/LRP1rQbnb0PzeG7D
	 9ubMAPNKmA9iVgLh9G3goiWbzNt7An9loNfl8EDhPNku+m44Y0uHWcNqikMQLTMMaULPQ
	 i7P1sNIxXOtZa5VtxnGd8wr/nnHrXFUEfcFb1vZrWHxdIaRUqKEgItrXP0zPFiilJsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HcIKbSJk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bb9v0ABL;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE5E606A335
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EE5E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HcIKbSJk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bb9v0ABL
Date: Thu, 10 Dec 2026 16:00:23 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918425;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZOAHqEnzUBnR+W+8kZmPfQB6dwrKNvX4d38VTItWSMI=;
	b=HcIKbSJkUaJsTI+CSuNwh1vaNtXkmYUw/EJL83fbLEQEO7nsXng1qZ8vkrX4bYX+EDPxe5
	8doikQ9gU8E265IehksqNg3SWD9WGaUh86tZj7mQ3dXJ18Vf40sN2eUvWwUBfv9+fwyU1+
	pd2mu3QQcC+S4w2CqqDQVG3IyXrdRfH8W5swVA/9uHJjoqxGNxVbrJQnuhYhdQdfoJp/Jr
	D7n+1dGkqmCodecy27VFX3sh4WqCpjtnXBTNP7PX1mSQ8AN0om/Wovr6Kf6LsyHdlrnOeJ
	U/5mMYqamDKjWrSTpPyuatE+tyidVd4RGQ+uwzjixZRcf26UiQFNcIHIvN4rGg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918425;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZOAHqEnzUBnR+W+8kZmPfQB6dwrKNvX4d38VTItWSMI=;
	b=bb9v0ABLefbEEJEwZWyEr0Hvks8zQMeUoTT+xj+Bl2IECYpKeYnl0NkoZ5EutWvbgjBMTo
	nT61mU/e2GhwZSCQ==
From: "thermal-bot for purofle" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: fix: build error with gcc 16:
 unused-but-set-variable
Cc: purofle <yuguo.or@isrc.iscas.ac.cn>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3Ccfbb1329ac34adbe6e18d5dd68b42eb8f58c096a=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3Ccfbb1329ac34adbe6e18d5dd68b42eb8f58c096a=2E17951943?=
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
Message-ID: <179691842320.3153827.16490857177328822525.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     c77e6ea4c10428af254e408ed4ec0d4d49af1ff2
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//c77e6ea4c10428af254e408ed4ec0d4d49af1ff2
Author:        purofle <yuguo.or@isrc.iscas.ac.cn>
AuthorDate:    Fri, 20 Nov 2026 18:18:36 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:57 +01:00

ACPICA: fix: build error with gcc 16: unused-but-set-variable

Since GCC 16, -Wunused-but-set-* warning options have been extended to
have multiple levels controlling what kinds of uses disable the warnings
for variables which are otherwise unused. Older versions of GCC only
implemented what has become -Wunused-but-set-variable=3D1 or
-Wunused-but-set-parameter=3D1, while the new default for
-Wunused-but-set-variable or -Wunused-but-set-parameter is =3D3 (the new
defaults are also used when these warnings are enabled by -Wall or
-Wextra, respectively). =3D2 ignores pre/post inc/decrements on the
variable, =3D3 also ignores compound assignments if the LHS variable is
not also used on the RHS.

Use ACPI_UNUSED_VAR on the NumCarats variable. This variable causes the
unused warning because its use is only compiled if ACPI_DEBUG_OUTPUT is
defined.

Link: https://github.com/acpica/acpica/commit/24aa4f85589b
Signed-off-by: purofle <yuguo.or@isrc.iscas.ac.cn>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/cfbb1329ac34adbe6e18d5dd68b42eb8f58c096a.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/nsaccess.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/acpi/acpica/nsaccess.c b/drivers/acpi/acpica/nsaccess.c
index a0c1a66..1e7945c 100644
--- a/drivers/acpi/acpica/nsaccess.c
+++ b/drivers/acpi/acpica/nsaccess.c
@@ -292,7 +292,7 @@ acpi_ns_lookup(union acpi_generic_state *scope_info,
 	struct acpi_namespace_node *current_node =3D NULL;
 	struct acpi_namespace_node *this_node =3D NULL;
 	u32 num_segments;
-	u32 num_carats;
+	u32 ACPI_UNUSED_VAR num_carats;
 	acpi_name simple_name;
 	acpi_object_type type_to_check_for;
 	acpi_object_type this_search_type;
