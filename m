Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253875;
	b=ZkqHKIuvydXgDkbUreITzy7MB4tzrp6VLB1HR5ccsqmb7Jb86AmL1JPK6F6ZtfloxIRT
	 EgryEVI+rE0WtmwE9KxvfvrsuoeMEM9BnhOwYx6QwZecHrWUBYXjQFb1jLQRPN3bDAl8J
	 8g0pccS7D8ggQGl531jOixyJI2LkeSUyvZ2YrdUgO1CiqcOSjYgXGV9m9GHpic5Fl4GTJ
	 r09qVZYpUAwA5iusf91gNCBEa93M9r8RKJBC+hfonP+oHHC2Wc59hQ8txIx8Mr/MNxpkT
	 f5jcKdSY+g1sZh8psuVsXuu1abpWzMAZToPjLRQWZx4Ty8JK+mI04N0zNPQGgsfjjmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253875;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o9IS12R9srBIP8Kk4AWDV+JEWT8UX0btnVR6E50y0gc=;
	b=GmJohIM0x/GKunKAF3m3MTpfvVMxyIm5e6KwOnr35O+H7/5rtk14aGeLb8/Fh8V5+Aaa
	 MDbXoq0ueWEBOzKLHt5pbIDHs33ICb4hgCYgn0aj3BVDgMUYismy17M79F7h+TKYvw4Mh
	 eDw8t/hJ5Er2Myk9V/co839p6vQZJlkNxpyxgILB+HXuU0O818KWHQmZf2fcxxEg48RHB
	 2AuY1mQmCe2dcuB7o8KuBUSw9M38h7bSuDhvTdTZolIlfM0FZ2Hn9W/15fqPCQxTLMt0/
	 MnYh1AVnLrnpoTjrQ7xya6FCTSMkMWiCQmJKLNxywk2hFG/vdc6hcsqxT+U/sLhmLGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pSKw+eg7;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 367B6606A687;
	Mon, 14 Dec 2026 13:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 367B6606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pSKw+eg7
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DD7601476;
	Mon, 14 Dec 2026 05:11:11 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E8FA93F632;
	Mon, 14 Dec 2026 05:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797253874; bh=JrGUdhIvWnk5Zn8zcGpAQWscClwMdWDznF9+tC41wA4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pSKw+eg7gzu+yO/lPaPkGXoMJTNyAmdYGtxQJz5ur8D0vhmuQrxW2y9G8it5Yt/IL
	 UaW5zoLHIK9EmojdWAP815NYl6pxYmRUJVa71p9Izf1J63Zzok1tHknPDFOOqXnTeH
	 R25qr5coI12vU6GaXguMv5R881C2cJqkLJop8+EE=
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
Subject: [PATCH v11 01/14] powercap: arm_scmi: Manage zone memory outside devres
Date: Mon, 14 Dec 2026 13:10:39 +0000
Message-Id: <20261214131052.272954-2-philip.radford@arm.com>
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

SCMI powercap zones embed a struct powercap_zone which is tied to
the powercap class device release path. Although powercap_unregister_zone
drops the device reference, the final actual release might not happen
straight away if userspace still has a sysfs reference.

Allocate SCMI root and zone storage and keep them alive with a kref
until all registered powercap zones have run their release callbacks.

Signed-off-by: Philip Radford <philip.radford@arm.com>
---
 drivers/powercap/arm_scmi_powercap.c | 59 ++++++++++++++++++++++------
 1 file changed, 48 insertions(+), 11 deletions(-)

diff --git a/drivers/powercap/arm_scmi_powercap.c b/drivers/powercap/arm_scmi_powercap.c
index 63a956cf8d2b..1265c0e799b2 100644
--- a/drivers/powercap/arm_scmi_powercap.c
+++ b/drivers/powercap/arm_scmi_powercap.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/device.h>
+#include <linux/kref.h>
 #include <linux/math.h>
 #include <linux/limits.h>
 #include <linux/list.h>
@@ -26,22 +27,38 @@ struct scmi_powercap_zone {
 	struct device *dev;
 	struct scmi_protocol_handle *ph;
 	const struct scmi_powercap_info *info;
+	struct scmi_powercap_root *root;
 	struct scmi_powercap_zone *spzones;
 	struct powercap_zone zone;
 	struct list_head node;
 };
 
 struct scmi_powercap_root {
+	struct kref kref;
 	unsigned int num_zones;
 	struct scmi_powercap_zone *spzones;
 	struct list_head *registered_zones;
 	struct list_head scmi_zones;
 };
 
+static void scmi_powercap_root_release(struct kref *kref)
+{
+	struct scmi_powercap_root *pr;
+
+	pr = container_of(kref, struct scmi_powercap_root, kref);
+
+	kfree(pr->registered_zones);
+	kfree(pr->spzones);
+	kfree(pr);
+}
+
 static struct powercap_control_type *scmi_top_pcntrl;
 
 static int scmi_powercap_zone_release(struct powercap_zone *pz)
 {
+	struct scmi_powercap_zone *spz = to_scmi_powercap_zone(pz);
+
+	kref_put(&spz->root->kref, scmi_powercap_root_release);
 	return 0;
 }
 
@@ -268,9 +285,13 @@ static void scmi_powercap_unregister_all_zones(struct scmi_powercap_root *pr)
 		if (!list_empty(&pr->registered_zones[i])) {
 			struct scmi_powercap_zone *spz;
 
-			list_for_each_entry(spz, &pr->registered_zones[i], node)
+			list_for_each_entry(spz, &pr->registered_zones[i], node) {
+				if (!spz->registered)
+					continue;
+				spz->registered = false;
 				powercap_unregister_zone(scmi_top_pcntrl,
 							 &spz->zone);
+			}
 		}
 	}
 }
@@ -309,6 +330,7 @@ static int scmi_powercap_register_zone(struct scmi_powercap_root *pr,
 				   parent ? &parent->zone : NULL,
 				   &zone_ops, 1, &constraint_ops);
 	if (!IS_ERR(z)) {
+		kref_get(&pr->kref);
 		spz->height = scmi_powercap_get_zone_height(spz);
 		spz->registered = true;
 		list_move(&spz->node, &pr->registered_zones[spz->height]);
@@ -432,26 +454,33 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 	if (IS_ERR(powercap_ops))
 		return PTR_ERR(powercap_ops);
 
-	pr = devm_kzalloc_obj(dev, *pr);
+	pr = kzalloc_obj(*pr, GFP_KERNEL);
 	if (!pr)
 		return -ENOMEM;
 
+	kref_init(&pr->kref);
+
 	ret = powercap_ops->num_domains_get(ph);
 	if (ret < 0) {
 		dev_err(dev, "number of powercap domains not found\n");
-		return ret;
+		goto err_put_root;
 	}
 	pr->num_zones = ret;
 
-	pr->spzones = devm_kzalloc_objs(dev, *pr->spzones, pr->num_zones);
-	if (!pr->spzones)
-		return -ENOMEM;
+	pr->spzones = kcalloc(pr->num_zones, sizeof(*pr->spzones), GFP_KERNEL);
+	if (!pr->spzones) {
+		ret = -ENOMEM;
+		goto err_put_root;
+	}
 
 	/* Allocate for worst possible scenario of maximum tree height. */
-	pr->registered_zones = devm_kzalloc_objs(dev, *pr->registered_zones,
-						 pr->num_zones);
-	if (!pr->registered_zones)
-		return -ENOMEM;
+	pr->registered_zones = kcalloc(pr->num_zones,
+				       sizeof(*pr->registered_zones),
+				       GFP_KERNEL);
+	if (!pr->registered_zones) {
+		ret = -ENOMEM;
+		goto err_put_root;
+	}
 
 	INIT_LIST_HEAD(&pr->scmi_zones);
 
@@ -465,6 +494,7 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 
 		spz->dev = dev;
 		spz->ph = ph;
+		spz->root = pr;
 		spz->spzones = pr->spzones;
 		INIT_LIST_HEAD(&spz->node);
 		INIT_LIST_HEAD(&pr->registered_zones[i]);
@@ -491,11 +521,17 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 	 */
 	ret = scmi_zones_register(dev, pr);
 	if (ret)
-		return ret;
+		goto err_unregister;
 
 	dev_set_drvdata(dev, pr);
 
 	return ret;
+
+err_unregister:
+	scmi_powercap_unregister_all_zones(pr);
+err_put_root:
+	kref_put(&pr->kref, scmi_powercap_root_release);
+	return ret;
 }
 
 static void scmi_powercap_remove(struct scmi_device *sdev)
@@ -504,6 +540,7 @@ static void scmi_powercap_remove(struct scmi_device *sdev)
 	struct scmi_powercap_root *pr = dev_get_drvdata(dev);
 
 	scmi_powercap_unregister_all_zones(pr);
+	kref_put(&pr->kref, scmi_powercap_root_release);
 }
 
 static const struct scmi_device_id scmi_id_table[] = {
-- 
2.34.1

