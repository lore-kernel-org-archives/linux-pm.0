Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253894;
	b=c9NkaPxM8bHdu6jZUIN8tjbP+sOvgrZ+H9gPqD7b+YcUc2Vb2MDJ7nP/xZkZLMCm/8AU
	 4sfdb9Vy5L6QPYLBHM8cQHibUZ8Im3Rd/OpqcDXdyS8xJtyKH5nrilL7W3uy2GhsY615S
	 kf7CedWBDp7uK7pRIbSfk852fVPvaq81tIgn65nj2nptWTPhil/vU3gX6UVKRsGfB9ERg
	 XUgxZn9lMq53Cgy4iam4zN123/HivNQ7B35DmCK2Xqmzd8XgzjhjyqTswgXV0R5HzUB1a
	 3Wk/YHKFGLJsuxMOhzIlB9YizW/+2badRDKG1Fnpu4WHN9CDbKbxm5x4ePEhSUbmkXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253894;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c7dyI5taMD58LBnsDT5LiNpoKwK07/gy9GQZfPRQY4k=;
	b=urdJyo2VFBdff68PtfhhAShP6ysqMBcQxmKO7RGgIOBLQyNBbfZNtRtTAMBroreKrmzA
	 gvt4YxwQyCHNnLIbKukeCQ61uMX+2WTOIReqBoGkb5Q7kFL92MWQM3VeGOgToVU6aFt3F
	 T5qORm8xE42OrHAtMmnoElf1qYYHVbPmOrHqKMpbxXRdhQyHyjvxdZcdn2UpqN1qJbVUn
	 l/H8OHWXG8qNqAg2BRZjgCOVEvTrwqjN2VQ+5Q+FuIPOriC2cR1AQwuzJ9F6EIygbmMfG
	 I5BeZGGqkgFanZbTM0/KENLspa2PUMDYq6qHK+iRy4t3Sz5WB85QCNFCunMfSqdFyyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=JP0udYoD;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75835606A32C;
	Mon, 14 Dec 2026 13:11:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75835606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=JP0udYoD
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1170E143D;
	Mon, 14 Dec 2026 05:11:31 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EBFD83F632;
	Mon, 14 Dec 2026 05:11:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797253893; bh=+Gby1Xz6R8VcrPgvsS++d1mAzE5ZypfW9RXFEnkoT4Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=JP0udYoDXj/UZ1mE4ODJBdKX/JV+UqL7QfipYIlNsYESJdG0GfWM1G7XnWoCXt9y5
	 VHIMmJsu5z0LIa146k+P02GAGp1i3OMq+QCRLshHUk3vt1MGEt//3Zxux72IjXq52n
	 TcH1S7W68GMsVct/sVy4PyTvqG4w22JKlIV3QNds=
From: Philip Radford <philip.radford@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: sudeep.holla@arm.com,
	james.quinlan@broadcom.com,
	f.fainelli@gmail.com,
	vincent.guittot@linaro.org,
	etienne.carriere@st.com,
	peng.fan@oss.nxp.com,
	michal.simek@amd.com,
	quic_sibis@quicinc.com,
	dan.carpenter@linaro.org,
	d-gole@ti.com,
	souvik.chakravarty@arm.com,
	Cristian Marussi <cristian.marussi@arm.com>,
	Philip Radford <philip.radford@arm.com>
Subject: [PATCH v11 07/14] firmware: arm_scmi: Add SCMIV4.0 Powercap notifications support
Date: Mon, 14 Dec 2026 13:10:45 +0000
Message-Id: <20261214131052.272954-8-philip.radford@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214131052.272954-1-philip.radford@arm.com>
References: <20261214131052.272954-1-philip.radford@arm.com>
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

From: Cristian Marussi <cristian.marussi@arm.com>

Extend notification support to the new SCMIv4.0 Powercap format that carry
also a CPL identifier where specified.

Since this addition completes SCMIv4.0 Powercap support bump also the
protocol version define.

Signed-off-by: Cristian Marussi <cristian.marussi@arm.com>
Signed-off-by: Philip Radford <philip.radford@arm.com>
---
V10->V11
- Moved CPC validation changes to previous patches
---
 drivers/firmware/arm_scmi/powercap.c | 15 +++++++++++----
 include/linux/scmi_protocol.h        |  3 ++-
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/firmware/arm_scmi/powercap.c b/drivers/firmware/arm_scmi/powercap.c
index 1efc9d53fdfd..64e901de0b19 100644
--- a/drivers/firmware/arm_scmi/powercap.c
+++ b/drivers/firmware/arm_scmi/powercap.c
@@ -18,7 +18,7 @@
 #include "notify.h"
 
 /* Updated only after ALL the mandatory features for that version are merged */
-#define SCMI_PROTOCOL_SUPPORTED_VERSION		0x20000
+#define SCMI_PROTOCOL_SUPPORTED_VERSION		0x30000
 
 #define CPL0	0
 
@@ -156,7 +156,8 @@ struct scmi_powercap_cap_changed_notify_payld {
 	__le32 agent_id;
 	__le32 domain_id;
 	__le32 power_cap;
-	__le32 pai;
+	__le32 avg_ivl;
+	__le32 cpli;
 };
 
 struct scmi_powercap_meas_changed_notify_payld {
@@ -1375,14 +1376,20 @@ scmi_powercap_fill_custom_report(const struct scmi_protocol_handle *ph,
 		const struct scmi_powercap_cap_changed_notify_payld *p = payld;
 		struct scmi_powercap_cap_changed_report *r = report;
 
-		if (sizeof(*p) != payld_sz)
+		if (payld_sz < offsetofend(struct scmi_powercap_cap_changed_notify_payld,
+					   avg_ivl))
 			break;
 
 		r->timestamp = timestamp;
 		r->agent_id = le32_to_cpu(p->agent_id);
 		r->domain_id = le32_to_cpu(p->domain_id);
 		r->power_cap = le32_to_cpu(p->power_cap);
-		r->pai = le32_to_cpu(p->pai);
+		r->avg_ivl = le32_to_cpu(p->avg_ivl);
+		if (payld_sz >= offsetofend(struct scmi_powercap_cap_changed_notify_payld,
+					    cpli))
+			r->cpli = le32_to_cpu(p->cpli);
+		else
+			r->cpli = 0;
 		*src_id = r->domain_id;
 		rep = r;
 		break;
diff --git a/include/linux/scmi_protocol.h b/include/linux/scmi_protocol.h
index b6bc7fabd099..e41e972c7e4f 100644
--- a/include/linux/scmi_protocol.h
+++ b/include/linux/scmi_protocol.h
@@ -1129,7 +1129,8 @@ struct scmi_powercap_cap_changed_report {
 	unsigned int	agent_id;
 	unsigned int	domain_id;
 	unsigned int	power_cap;
-	unsigned int	pai;
+	unsigned int	avg_ivl;
+	unsigned int	cpli;
 };
 
 struct scmi_powercap_meas_changed_report {
-- 
2.34.1

