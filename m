Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253913;
	b=KksmsPH6GEJtbrdHafpdnmkVdimIri5T62ZC9LaRqmmHQHSlS8qV8qB1DoXOz9hdSAvC
	 3VPeXEoT3zr9ye3u0GSvgM4armCEBZtJ1lwBeiDBg6nrjxa8K1n/4HvwySS5MWRwDB3F0
	 fZAzQJCPHF6J/2OAI21bytfaDYg8MtrytAx4EKKpGriiWPWjqrWMY0POzWIBF+QPg8hpi
	 1MtWvgRvwtBvL3naRmFXZINWE70Qx5AAGKRAf8vm0tnyOE343s4IW0YODN4od1HwM2JoC
	 URs4MTG05Fd5P85xi37zJoCnOXD4HXQZEW4FNABipq8e+EwacCKaupCBYyj5taj/CzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253913;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3aSUoyJfWhjlVSWbA1/rZZVD73BmU8x/oKI/a7eZ2HQ=;
	b=KiGsGlupg+Ymh8QCfSSdgxhhEq5cJ4xL4QFrzb1WTXztFVyC9jjSrygJMos/uKA5vrR9
	 yT4hCo8vKwkEcfScm9TaXBezYIuY9ArPXKGQXUpin4VPjY0FSOAr1rhquWI0WE+MQRaSb
	 d0tM9egm3MZTFYjluRjaMcKF2EDP3RrQCoLeiTZZ8LXaa28zKkgrfLg3F9vkr/luL3fZp
	 SE3evHyvd4zL7B0RmdGiqVYjabMJKLaIa4iG77nH5rDq9Iukev5ggepr9VwyucAGRjI9G
	 t7bC6cZIEH2AqS513Q8oXFUi+zjlR9aJ/6hiL8qnT0eE+JGOYvcAhJ+p7Q9y45v49DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=d7OHyeEQ;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7E69606A69F;
	Mon, 14 Dec 2026 13:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E69606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=d7OHyeEQ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9DB51143D;
	Mon, 14 Dec 2026 05:11:49 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A6FF93F632;
	Mon, 14 Dec 2026 05:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797253912; bh=WgM6L64IAP3/oTLyXQebVKyH9HM43XO8UQuE6yzuP8Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=d7OHyeEQOnTnz3e04WUHUMCGlE4eLQRFnPj5kLnomiiKfydC1Orj9IVy8o6gewCAY
	 btxVIlcNR9eF+zy+r1rQCZJTgCvofMk62lzag9k2xTDkIzfNEzMZd0hA29fm+vIeXK
	 bzFHZ5chGZ9mXXwgNn01PNEDcoSyiekuHFbCUiZw=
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
Subject: [PATCH v11 13/14] powercap: arm_scmi: Add get_power_uw to synthetic node
Date: Mon, 14 Dec 2026 13:10:51 +0000
Message-Id: <20261214131052.272954-14-philip.radford@arm.com>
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

Exposes the current power usage from the immediate children of the
synthetic (root) powercap node. Iterates over pr->spzones and sums per-zone
power. Domains without powercap monitoring are skipped. If none of the
children can be measured, return -ENODATA.

Signed-off-by: Philip Radford <philip.radford@arm.com>
---
V9->V10
- skip immediate child zones that do not support power monitoring
- return -ENODATA if none of the synthetic root children can be measured
---
 drivers/powercap/arm_scmi_powercap.c | 43 ++++++++++++++++++++++++++--
 1 file changed, 41 insertions(+), 2 deletions(-)

diff --git a/drivers/powercap/arm_scmi_powercap.c b/drivers/powercap/arm_scmi_powercap.c
index b3c9c7247910..5a2f8c3b9f17 100644
--- a/drivers/powercap/arm_scmi_powercap.c
+++ b/drivers/powercap/arm_scmi_powercap.c
@@ -446,9 +446,48 @@ static int instance_root_release(struct powercap_zone *pz)
 	return 0;
 }
 
-static int instance_root_get_power_uw(struct powercap_zone *pz, u64 *v)
+static int instance_root_get_power_uw(struct powercap_zone *pz, u64 *power_uw)
 {
-	*v = 0;
+	struct scmi_powercap_root *pr = to_scmi_powercap_root(pz);
+	struct scmi_powercap_zone *child;
+
+	u64 p, acc = 0;
+	int i, ret;
+	bool measured = false;
+
+	if (!pz || !power_uw)
+		return -EINVAL;
+
+	for (i = 0; i < pr->num_zones; i++) {
+		child = &pr->spzones[i];
+
+		if (!child->registered || child->invalid)
+			continue;
+
+		if (child->info->parent_id != SCMI_POWERCAP_ROOT_ZONE_ID)
+			continue;
+
+		/*
+		 * The synthetic root reports the sum of measurable immediate children.
+		 * Control-only children do not contribute to the sum.
+		 */
+		if (!child->info->powercap_monitoring)
+			continue;
+
+		ret = scmi_powercap_get_power_uw(&child->zone, &p);
+		if (ret) {
+			dev_dbg(child->dev, "Failed to read child power: %d\n", ret);
+			return ret;
+		}
+
+		acc += p;
+		measured = true;
+	}
+
+	if (!measured)
+		return -ENODATA;
+
+	*power_uw = acc;
 	return 0;
 }
 
-- 
2.34.1

