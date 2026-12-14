Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253897;
	b=Ff/w+XeEz/ithaQWHN4xNoCJDLFI4loxOZK5op/lzt3DSvvWosSZ0mauBjY5ETtBu2/F
	 O1DEvEWS8+Y8/WLDq5Qz8bgo/oYPT5jh24y5uAN7ioSJa23smDF7gWkWlF4i5SgM/yV/V
	 OoDCk2wcrsVAV4mawzHeTGvbZ6XFLAGwYKktcPqLuWbc4wWdgAcTzA7q0lo7HJIhQQqyq
	 LLRzQFGYhDX3gLOiayhamc2k+MTqzrxv5Wp+wgBEczdvkUPNXOHRTcoc+VPdY6Ul9ZR+Q
	 RBJFEaCORsW36i4cq7do6nZLzI/HlSe0PwByRt4kv2I6XOavgd+Esy8VBbpDGeXBbAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253897;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GzH/tc28ZDoC3+gLl5w5saLN3Wl/B6xxgn6GbPCFHDg=;
	b=eTvg+GeSO4dnJ5jh4BIUjpUq7YLYo7iU4pp50Nk3mOUxwClBSdTBnqXK8tkM0zpsy+ue
	 ag+I3BVFsHV6skWxz11CXwKIxWPLuICs1zYvnSVbR4i5HJd7yrd5I9kIgvHxtlCAUpQUP
	 cv4J2CBNuyY4TE6nZVOAZMBErRgBawsaxb+I/BaiNk8PZ6iHxvzThDMGNAYTG7JvBUbnN
	 DYEGRHJKwvfT8GfyVRT0ofUcolQBpUDpbrka8mMLuFQ8W9AaUyKNf9eWRU8EZH1f0xhi1
	 3GR8Ttj2Vr85trUdF9KAp69UfI+Qv/OVkIW44XxMdBVVQlRLYh1EIoHAVdRnQw9rWVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=F1Jaor9g;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A07D606A68B;
	Mon, 14 Dec 2026 13:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A07D606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=F1Jaor9g
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 132211764;
	Mon, 14 Dec 2026 05:11:34 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 216113F632;
	Mon, 14 Dec 2026 05:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797253896; bh=KM6ThKVIb5vUffy0vLrg3v+cy1W2LUk10q9gldqRwPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=F1Jaor9guJ2je/6G/BHOBeIj2Ie9YYbsSgE9uq5kkuVJul+RsWlWOZyTxT2mSe+yh
	 5LQwQH2Do6/iUWUULw9AdaBUAQdfnjt/UN164MOlffMIvuhOhFIGfb2PjHfeJ25ihw
	 veuVF7uZPWPXZ+kTp/mDezw2x8PwqhhoUocaPKjc=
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
	Philip Radford <philip.radford@arm.com>
Subject: [PATCH v11 08/14] firmware: arm_scmi: Extend powercap report to include MAI
Date: Mon, 14 Dec 2026 13:10:46 +0000
Message-Id: <20261214131052.272954-9-philip.radford@arm.com>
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

Extend scmi_powercap_meas_changed_report to include MAI change
notifications.

Signed-off-by: Philip Radford <philip.radford@arm.com>
---
V10->V11
- Tightened version specific MAI reporting logic
- Updated documentation in include/linux/scmi_protocol.h
---
 drivers/firmware/arm_scmi/powercap.c | 28 ++++++++++++++++++++--------
 include/linux/scmi_protocol.h        |  3 +++
 2 files changed, 23 insertions(+), 8 deletions(-)

diff --git a/drivers/firmware/arm_scmi/powercap.c b/drivers/firmware/arm_scmi/powercap.c
index 64e901de0b19..80535d48b519 100644
--- a/drivers/firmware/arm_scmi/powercap.c
+++ b/drivers/firmware/arm_scmi/powercap.c
@@ -11,6 +11,7 @@
 #include <linux/io.h>
 #include <linux/module.h>
 #include <linux/scmi_protocol.h>
+#include <linux/stddef.h>
 
 #include <trace/events/scmi.h>
 
@@ -21,6 +22,8 @@
 #define SCMI_PROTOCOL_SUPPORTED_VERSION		0x30000
 
 #define CPL0	0
+#define SZ_V3 (sizeof(struct scmi_powercap_meas_changed_notify_payld))
+#define SZ_V2 (SZ_V3 - sizeof(__le32))
 
 enum scmi_powercap_protocol_cmd {
 	POWERCAP_DOMAIN_ATTRIBUTES = 0x3,
@@ -164,6 +167,7 @@ struct scmi_powercap_meas_changed_notify_payld {
 	__le32 agent_id;
 	__le32 domain_id;
 	__le32 power;
+	__le32 mai;
 };
 
 struct scmi_msg_powercap_cpc {
@@ -1264,20 +1268,21 @@ static int scmi_powercap_notify(const struct scmi_protocol_handle *ph,
 		struct scmi_msg_powercap_notify_thresh *notify;
 
 		/*
-		 * Note that we have to pick the most recently configured
-		 * thresholds to build a proper POWERCAP_MEASUREMENTS_NOTIFY
-		 * enable request and we fail, complaining, if no thresholds
-		 * were ever set, since this is an indication the API has been
-		 * used wrongly.
+		 * Build the POWERCAP_MEASUREMENTS_NOTIFY enable request using the
+		 * most recently configured thresholds.
+		 *
+		 * The absence of thresholds is not considered an error:
+		 * notifications can still be generated to report MAI changes, even
+		 * when low and high are set to zero.
 		 */
 		ret = scmi_powercap_measurements_threshold_get(ph, domain,
 							       &low, &high);
 		if (ret)
 			return ret;
 
-		if (enable && !low && !high) {
+		if (enable && PROTOCOL_REV_MAJOR(ph->version) < 0x3 && !low && !high) {
 			dev_err(ph->dev,
-				"Invalid Measurements Notify thresholds: %u/%u\n",
+				"Invalid Measurements Notify Thresholds: %u/%u\n",
 				low, high);
 			return -EINVAL;
 		}
@@ -1398,14 +1403,21 @@ scmi_powercap_fill_custom_report(const struct scmi_protocol_handle *ph,
 	{
 		const struct scmi_powercap_meas_changed_notify_payld *p = payld;
 		struct scmi_powercap_meas_changed_report *r = report;
+		size_t expected_sz;
+
+		expected_sz = PROTOCOL_REV_MAJOR(ph->version) >= 0x3 ? SZ_V3 : SZ_V2;
 
-		if (sizeof(*p) != payld_sz)
+		if (payld_sz != expected_sz)
 			break;
 
 		r->timestamp = timestamp;
 		r->agent_id = le32_to_cpu(p->agent_id);
 		r->domain_id = le32_to_cpu(p->domain_id);
 		r->power = le32_to_cpu(p->power);
+		r->mai = 0;
+		if (PROTOCOL_REV_MAJOR(ph->version) >= 0x3)
+			r->mai = le32_to_cpu(p->mai);
+
 		*src_id = r->domain_id;
 		rep = r;
 		break;
diff --git a/include/linux/scmi_protocol.h b/include/linux/scmi_protocol.h
index e41e972c7e4f..a827cdafc179 100644
--- a/include/linux/scmi_protocol.h
+++ b/include/linux/scmi_protocol.h
@@ -738,6 +738,8 @@ struct scmi_powercap_info {
  *				enabled it will also trigger, transparently, a
  *				proper update of the power thresholds configured
  *				in the SCMI backend server.
+ *				V3+ of this protocol can receive MAI-change
+ *				notifications without non-zero thresholds.
  * @measurements_threshold_get: get the currently configured low and high power
  *				thresholds used when registering callbacks for
  *				notification POWERCAP_MEASUREMENTS_NOTIFY.
@@ -1138,5 +1140,6 @@ struct scmi_powercap_meas_changed_report {
 	unsigned int	agent_id;
 	unsigned int	domain_id;
 	unsigned int	power;
+	unsigned int	mai;
 };
 #endif /* _LINUX_SCMI_PROTOCOL_H */
-- 
2.34.1

