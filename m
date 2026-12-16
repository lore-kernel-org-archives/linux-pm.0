Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.81.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459815;
	b=F++VPLzRYC3ICActZ/4T0YEpJTESqbqpxir49uE7maC4XLJOoOxhOv6xgZYimJDxNor+
	 2bx+z157NIRu+z8CASF5kPtqAxBvywthHNjwZZbhaACwySU0/1mEaPJpM/6bt0qkq4y5k
	 aXyojQ/S+J8BP+4gi1kdr01EkV4781vsyI+OWzzZlDTYx3nrkDb5GIWPWMj0KC+U24zMm
	 us9LAqRScpcth90UaOwrYImEfrBB7TS9pR3OvPQt3090dgd+B8Vjf5NdcsbX4pN3ViGbW
	 D4TalTkqF3ODzAOTk92fVMjigMdjop8Vxe09evJJWhk375ATRmoHljzLyuIj1ZfNb2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459815;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=eenFkZ8bmYRTsYiSfzENnv8PB2a4DFMgT8cyqTIab94=;
	b=DeUqgBeU9kDrw1PPk194vzbKAyQ/3JD3ZnniYNqBGZZ0r3Aod3NGgYWLm0mMZSCFxw5o
	 Y1Mw3MWFpWv7coQLjqdf5MZUZEa2JPDU74F98ZDFek6OPYfM83jg8OOhPH+rEBuVkums2
	 uFnMgoYp9UmgipUXsocY4Kv48qO+iWIPaO/OlkIsj7QP2njcJYHpKOSTbnuCPE8IlQlsK
	 OyRaigrDITHDDOChJcMvwGleZCx0n+BtblT6kqelyuucmrG392Kk9cqcrg0fS6BlUYzpF
	 53AePktthzCXu1rG1sV7ndif4+3ObXsGfKEY3RtemXpbGC0DWP/skgWv8+Wdmx95Xbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=piie.net;
	spf=pass smtp.mailfrom=piie.net;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver1 header.b=hxew711C;
	dkim=pass header.d=piie.net header.i=@piie.net header.a=rsa-sha256 header.s=secureserver1 header.b=vgei6XQ0;
	arc=none smtp.remote-ip=92.204.81.218
Received: from sxplsmtpa04-09.prod.sxb1.secureserver.net (sxplsmtpa04-09.prod.sxb1.secureserver.net [92.204.81.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A85606A320
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 22:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2A85606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=piie.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=piie.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver1 header.b=hxew711C;
	dkim=pass (2048-bit key, unprotected) header.d=piie.net header.i=@piie.net header.a=rsa-sha256 header.s=secureserver1 header.b=vgei6XQ0
Received: from localhost ([109.90.180.58])
	by :SMTPAUTH: with ESMTPSA
	id dxP1x2f4xXoQtdxP4xPNHR; Wed, 16 Dec 2026 22:23:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver1; t=1797459800;
	bh=eenFkZ8bmYRTsYiSfzENnv8PB2a4DFMgT8cyqTIab94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hxew711CWOuCf2ysolyiV9DhTRbvQbhMcuOoa6dlp8B2B5B0utrI1Yu6Ws8fHwHIw
	 b570L/ApO0YjjK8MMda+2IMM+EDyrev5kXxfpMwN0JDZ5xCQQVzqHZQEkL4cJXD7pa
	 ISpQKEZxSFxqZ8M99MlMMBSqpr6uUqe9oePzsMM7EZIa9aD5kg/pDg/yNMyMaydXcq
	 /J7XLeBCSySGhFIeDwoeyoqCX90bH56F3jodzNphVroBx12aeKJa18bmZJgj/v4Qci
	 bn8GUY2c8j1zgW4uYwtn7PCCrXXG+ZeWVzz2SVKqvSxK46taN45FQJJQ/AxgS51Ipz
	 lCfxzfG+M4kKQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=piie.net;
	s=secureserver1; t=1797459800;
	bh=eenFkZ8bmYRTsYiSfzENnv8PB2a4DFMgT8cyqTIab94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vgei6XQ00jFwGCZx9GUrNUh7cXFCXdYdiWosnKNrfNcOR6t4dYonmzowbimFlE9ha
	 Cr0DHf6qTgIWao3nJCKd/Z0VtN1qXD16wBw1bl8pwTRXMEHbw8welNTP6t4tM6mQlI
	 puoYVeoe10TGh9WPmYWAWKeW0frvKYveAkxIgm96UqPYWLcBngEJJ743X5QLZejSG+
	 iCcmlhjLhBRBXsjERtIugBV/GA/HeJts77uO6KIvy8gnZTKyd7Wwtb2UVGb18Imy91
	 CZFGJWK81fSkCqt4QW33WOH2oIqTk9EDmItw0IqIHpYVP/ikK0aN5jYYFfyVnwAMor
	 6EWSJplk9SUxA==
X-CMAE-Analysis: v=2.4 cv=IfUSymqa c=1 sm=1 tr=0 ts=6b230f57
 a=ujCVow8R4Y5jPCx6COW8WA==:117 a=ujCVow8R4Y5jPCx6COW8WA==:17 a=t3YNmgBSAAAA:8
 a=6HpN5O2_Ru_TbRtgFXsA:9 a=ctH_qozkpUrkr3SVbfwb:22
Feedback-ID: df604d6481408e56a2ac1a6f20680d9a:piie.net:ssnet
X-SECURESERVER-ACCT: peter@piie.net
From: Peter Kaestle <peter@piie.net>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	linux-pm@vger.kernel.org
Subject: [PATCH 5/7] thermal: bang_bang: Reapply cooling targets when enabling a zone
Date: Wed, 16 Dec 2026 23:22:34 +0100
Message-ID: <20261216222238.58175-6-peter@piie.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216222238.58175-1-peter@piie.net>
References: <20261216222238.58175-1-peter@piie.net>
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
X-CMAE-Envelope: MS4xfGOn4aG4Yw+ZBshfyFKnhYv7ZCFBSpCpazJNdLg9NnKH/lbJ0v+NB1Zr2uZyWay0lVMgGA9YUzY/6a2tZz/E2AsquYRV+mom3AXW5MSCLWjeu3RRAkVL
 5CVklBfVEmNZofuQi+BL57DTB22rmIyfYwQu7x83/CKgkkl51qyUQkAnbzsrwn5UsLloJbP0h4WSQfZ9rXg4zvspahXclbOO1yGY6En3+a/26AObH58A1fX6
 jJSFwvmTwZWW4khUKlFBBnSr4CpaZkpMF5IqLKRXZ7eF6rRxQQ0/WV7PNHzmRXfpX1HRUoYwd76J7tXrzf8S0n1LpymKuiCU6GTNaKESf8ye9FIGZcRXaH1T
 UnQ4TzhtBZfCblds8jSnlzK/o3sSRmax4khlju4uu0+iB3neWqeVaGWiAwcoIXDnpDnjwWEgQYxdEUsJOYdbkk2MpDS0Gg==

A thermal zone driver can change the hardware cooling state while the
zone is disabled. On re-enable, bang_bang can skip programming the
cooling device because its target is already initialized. On acerhdf
this leaves the fan in firmware auto mode below the fan-off threshold.

Notify the governor when enabling a zone, before the first temperature
update. Mark bang_bang cooling instances uninitialized so the governor
reapplies their targets even if no trip was crossed.

Assisted-by: Codex (gpt-6.2-sol)
Signed-off-by: Peter Kaestle <peter@piie.net>
---
 drivers/thermal/gov_bang_bang.c | 13 +++++++++++++
 drivers/thermal/thermal_core.c  |  3 +++
 2 files changed, 16 insertions(+)

diff --git a/drivers/thermal/gov_bang_bang.c b/drivers/thermal/gov_bang_bang.c
index 51951967d67f..952c84ba2710 100644
--- a/drivers/thermal/gov_bang_bang.c
+++ b/drivers/thermal/gov_bang_bang.c
@@ -118,6 +118,19 @@ static void bang_bang_update_tz(struct thermal_zone_device *tz,
 	 */
 	if (reason == THERMAL_TZ_BIND_CDEV || reason == THERMAL_TZ_RESUME)
 		tz->governor_data = NULL;
+
+	/* Cooling state may have changed while the zone was disabled. */
+	if (reason == THERMAL_DEVICE_UP) {
+		const struct thermal_trip_desc *td;
+		struct thermal_instance *instance;
+
+		for_each_trip_desc(tz, td) {
+			list_for_each_entry(instance, &td->thermal_instances, trip_node)
+				instance->initialized = false;
+		}
+
+		tz->governor_data = NULL;
+	}
 }
 
 static struct thermal_governor thermal_gov_bang_bang = {
diff --git a/drivers/thermal/thermal_core.c b/drivers/thermal/thermal_core.c
index e8d4da0aeac3..f83f9dfdcd83 100644
--- a/drivers/thermal/thermal_core.c
+++ b/drivers/thermal/thermal_core.c
@@ -613,6 +613,9 @@ static int thermal_zone_device_set_mode(struct thermal_zone_device *tz,
 	if (ret)
 		return ret;
 
+	if (mode == THERMAL_DEVICE_ENABLED)
+		thermal_governor_update_tz(tz, THERMAL_DEVICE_UP);
+
 	__thermal_zone_device_update(tz, THERMAL_EVENT_UNSPECIFIED);
 
 	if (mode == THERMAL_DEVICE_ENABLED)
