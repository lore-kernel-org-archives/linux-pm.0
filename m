Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253878;
	b=JaFSr28nt9PkuxTfXPHbeLSS0K6G4gRUGqel4u4g9XJDy05459ushic5t1JLs7v5PGHn
	 /Pj/LlPZ2dEhyLec8dQ2IbOJA1KjsOiUjQlmf5RdK9biR/N+LH9a506EFVXRvbVltmr3L
	 MeIxqZriN6A+0BIsRBtzE7eu9Wf4R8VeJ735blm5cLCMX3RfyciuqDWy3geB68ub2F4BP
	 ThGy6jt2+3MAR5S3x0gigvooB8WJp9Nmv4rGE0FNAZnjFwQJTaG/+zTppST9RHj0LQB/v
	 L6wi00irUBkPAz14hydNxwPz2TdgfMryZT2wk51+WErHlOJzQOKTM5L0vzNCxq7YoTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253878;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6J8QG+QqckjmhyxXlrksIJBdVnvCY/8mRfYrjnUozp0=;
	b=tGgkeAz5vZv3ijhFkDj0BIBE1yXA5bY2g/mm9kDDDzffw6ExPUiSUhBaBDTuNbYOr4EE
	 TO0Q3DTBWK5J+o+ohnYnvN6QOHhgmghMOwCSb1tNXjoNgWWsr3MCzSR3QLISdmPdNptLq
	 iW1tN3tkNxsK4+cUa366Hfyw4VPD5K/VPcMPXDtxmxnP3NP+ct03IkpSLGpDe+WbAqa3T
	 jRdw1ZLQdr7SOeOFZXkW2DpSMqqMX8v6IHYwwhllykomO9zYQxV/BvdEoRC5Ga0SXLKbo
	 FoAVRmDpTilKD3qrW7gsVEXOa2NeGNaF9CqTl/g/PrA0GruwczzvDTQ9vHCCBRclxCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dCSkTrnT;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 343C6606A327;
	Mon, 14 Dec 2026 13:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 343C6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dCSkTrnT
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E2B29143D;
	Mon, 14 Dec 2026 05:11:14 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EFBC83F632;
	Mon, 14 Dec 2026 05:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797253877; bh=b44DEkUR7FPcIdDEJuCwlbN4gymoqSbiOsYs9Vd9+54=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dCSkTrnTfm1U16G/XODLrfZ5hnG97D0fGKg0nuAQeCyplamp2/I9KuulrEtc4eenj
	 tgiArH6ZgiN4HTtidQAfqnB0HoNiYhUpxeEOXzFBNS0DuF5U8vUaXOuUSg+rV6YoVG
	 asnyLtRb42XfijtXh4/r/DhJWy8DCi/ojYxAzFhE=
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
Subject: [PATCH v11 02/14] powercap: Add enable disable control-type
Date: Mon, 14 Dec 2026 13:10:40 +0000
Message-Id: <20261214131052.272954-3-philip.radford@arm.com>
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

Add functionality to disable or enable the Powercap control-type by writing
directly into sys/class/powercap/arm-scmi/enabled.

Signed-off-by: Philip Radford <philip.radford@arm.com>
---
V10->V11
- Introduced mutex_lock while registering powercap domains to prevent
  race conditions with exposure of control-type in sysfs
- refactored contol-type enable callbacks to use cleanup.h
V9->V10
- changed control-type enable writes to snapshot per-zone state instead of
  aggregate
- cancel enable/disable writes if a root child zone is not configurable
- roll back changed zones on failure
- changed control-type enable reads to report enabled if any root child zone
  is enabled
---
 drivers/powercap/arm_scmi_powercap.c | 175 ++++++++++++++++++++++++++-
 1 file changed, 171 insertions(+), 4 deletions(-)

diff --git a/drivers/powercap/arm_scmi_powercap.c b/drivers/powercap/arm_scmi_powercap.c
index 1265c0e799b2..69d5081c9ba0 100644
--- a/drivers/powercap/arm_scmi_powercap.c
+++ b/drivers/powercap/arm_scmi_powercap.c
@@ -5,6 +5,7 @@
  * Copyright (C) 2022 ARM Ltd.
  */
 
+#include <linux/cleanup.h>
 #include <linux/device.h>
 #include <linux/kref.h>
 #include <linux/math.h>
@@ -36,6 +37,8 @@ struct scmi_powercap_zone {
 struct scmi_powercap_root {
 	struct kref kref;
 	unsigned int num_zones;
+	bool enabled;
+	struct list_head node;
 	struct scmi_powercap_zone *spzones;
 	struct list_head *registered_zones;
 	struct list_head scmi_zones;
@@ -52,8 +55,155 @@ static void scmi_powercap_root_release(struct kref *kref)
 	kfree(pr);
 }
 
+static LIST_HEAD(scmi_powercap_roots);
+static DEFINE_MUTEX(scmi_powercap_roots_lock);
+
 static struct powercap_control_type *scmi_top_pcntrl;
 
+static bool scmi_powercap_is_control_type_child(const struct scmi_powercap_zone *spz)
+{
+	return spz->registered && !spz->invalid &&
+	       spz->info->parent_id == SCMI_POWERCAP_ROOT_ZONE_ID;
+}
+
+static int
+scmi_powercap_read_root_children_enable_state(struct scmi_powercap_root *pr, bool *mode)
+{
+	struct scmi_powercap_zone *spz;
+	bool enabled;
+	int i, ret;
+
+	*mode = false;
+
+	for (i = 0; i < pr->num_zones; i++) {
+		spz = &pr->spzones[i];
+
+		if (!scmi_powercap_is_control_type_child(spz))
+			continue;
+
+		ret = powercap_ops->cap_enable_get(spz->ph, spz->info->id, &enabled);
+		if (ret)
+			return ret;
+
+		if (enabled) {
+			*mode = true;
+			return 0;
+		}
+	}
+
+	return 0;
+}
+
+struct scmi_powercap_zone_state {
+	struct scmi_powercap_zone *spz;
+	bool prev_enabled;
+	bool changed;
+};
+
+static int
+scmi_powercap_control_type_set_enable(struct powercap_control_type *pct, bool mode)
+{
+	struct scmi_powercap_zone_state *states __free(kfree) = NULL;
+	struct scmi_powercap_root *pr;
+	struct scmi_powercap_zone *spz;
+	int num_zones = 0, nr_states = 0;
+	int i, ret = 0;
+
+	guard(mutex)(&scmi_powercap_roots_lock);
+	list_for_each_entry(pr, &scmi_powercap_roots, node) {
+		for (i = 0; i < pr->num_zones; i++) {
+			spz = &pr->spzones[i];
+
+			if (scmi_powercap_is_control_type_child(spz))
+				num_zones++;
+		}
+	}
+
+	states = kcalloc(num_zones, sizeof(*states), GFP_KERNEL);
+	if (!states)
+		return -ENOMEM;
+
+	list_for_each_entry(pr, &scmi_powercap_roots, node) {
+		for (i = 0; i < pr->num_zones; i++) {
+			spz = &pr->spzones[i];
+
+			if (!scmi_powercap_is_control_type_child(spz))
+				continue;
+
+			if (!spz->info->powercap_cap_config)
+				return -EOPNOTSUPP;
+
+			states[nr_states].spz = spz;
+
+			ret = powercap_ops->cap_enable_get(spz->ph, spz->info->id,
+							   &states[nr_states].prev_enabled);
+
+			if (ret)
+				return ret;
+
+			nr_states++;
+		}
+	}
+
+	for (i = 0; i < nr_states; i++) {
+		spz = states[i].spz;
+
+		if (states[i].prev_enabled == mode)
+			continue;
+
+		ret = powercap_ops->cap_enable_set(spz->ph, spz->info->id, mode);
+		if (ret)
+			break;
+
+		states[i].changed = true;
+	}
+
+	if (!ret)
+		return 0;
+
+	while (i--) {
+		spz = states[i].spz;
+
+		if (!states[i].changed)
+			continue;
+
+		powercap_ops->cap_enable_set(spz->ph, spz->info->id,
+					     states[i].prev_enabled);
+	}
+
+	return ret;
+}
+
+static int
+scmi_powercap_control_type_get_enable(struct powercap_control_type *pct, bool *mode)
+{
+	struct scmi_powercap_root *pr;
+	int ret = 0;
+
+	*mode = false;
+
+	guard(mutex)(&scmi_powercap_roots_lock);
+
+	list_for_each_entry(pr, &scmi_powercap_roots, node) {
+		ret = scmi_powercap_read_root_children_enable_state(pr, &pr->enabled);
+
+		if (ret)
+			return ret;
+
+		if (pr->enabled) {
+			*mode = true;
+			return 0;
+		}
+	}
+
+	return 0;
+}
+
+static const struct powercap_control_type_ops scmi_powercap_control_type_ops = {
+	.set_enable = scmi_powercap_control_type_set_enable,
+	.get_enable = scmi_powercap_control_type_get_enable,
+};
+
 static int scmi_powercap_zone_release(struct powercap_zone *pz)
 {
 	struct scmi_powercap_zone *spz = to_scmi_powercap_zone(pz);
@@ -519,16 +669,28 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 	 * Scan array of retrieved SCMI powercap domains and register them
 	 * recursively starting from the root domains.
 	 */
+	INIT_LIST_HEAD(&pr->node);
+
+	mutex_lock(&scmi_powercap_roots_lock);
+
 	ret = scmi_zones_register(dev, pr);
 	if (ret)
-		goto err_unregister;
+		goto err_unlock_unregister;
+
+	ret = scmi_powercap_read_root_children_enable_state(pr, &pr->enabled);
+	if (ret)
+		goto err_unlock_unregister;
+
+	list_add_tail(&pr->node, &scmi_powercap_roots);
+	mutex_unlock(&scmi_powercap_roots_lock);
 
 	dev_set_drvdata(dev, pr);
 
-	return ret;
+	return 0;
 
-err_unregister:
+err_unlock_unregister:
 	scmi_powercap_unregister_all_zones(pr);
+	mutex_unlock(&scmi_powercap_roots_lock);
 err_put_root:
 	kref_put(&pr->kref, scmi_powercap_root_release);
 	return ret;
@@ -539,7 +701,11 @@ static void scmi_powercap_remove(struct scmi_device *sdev)
 	struct device *dev = &sdev->dev;
 	struct scmi_powercap_root *pr = dev_get_drvdata(dev);
 
+	mutex_lock(&scmi_powercap_roots_lock);
+	list_del(&pr->node);
 	scmi_powercap_unregister_all_zones(pr);
+	mutex_unlock(&scmi_powercap_roots_lock);
+
 	kref_put(&pr->kref, scmi_powercap_root_release);
 }
 
@@ -560,7 +726,8 @@ static int __init scmi_powercap_init(void)
 {
 	int ret;
 
-	scmi_top_pcntrl = powercap_register_control_type(NULL, "arm-scmi", NULL);
+	scmi_top_pcntrl = powercap_register_control_type(NULL, "arm-scmi",
+							 &scmi_powercap_control_type_ops);
 	if (IS_ERR(scmi_top_pcntrl))
 		return PTR_ERR(scmi_top_pcntrl);
 
-- 
2.34.1

