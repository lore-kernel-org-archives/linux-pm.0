Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253911;
	b=Iq658tTeIjXIKzF1krX9psblB85hhTfShfmsMrqSVK5PLOJawF72Ly9DuaBr5f8th22P
	 st0TzaS3/TjAFFBmEqxF8GGlVyoFVze/+XaHLAJtxgUsqOMAgwKoAMpibWS89PiC9vE2E
	 9aapUFUcjZrYy6QlvKlsI3uKW4S0m4JOerc3SB08/bmEv7Miv+Nu49OdJNrVVOzaQ6z6O
	 LDfnKaDTCvVFjNASPc9EL1mQ41v6QDM9Nv6c+qz+XvQ81D8NmXtefrfp9jBl4OHySZyz4
	 lPkWPzmhqU3kKSp5e4i1vy7AtXwbLhbHpU9aoJg9V9yI6R8dDHbOVR+QpCXW8czjdgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253911;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fnNOy87k2ugD3s6RDrOoaZCcIV22tIEaaPvsTeHeJUY=;
	b=1wEDBt+SrWXQtKKt6xSV0epWFuPfEjbVbcIwYJOvSjSkAA2s1VRd3T9lf1gogCujzqzL
	 RJMPCSXdq2e8QdEmXJQJSmVY2mg3hh4QNaxXGw26Favg5LBJMRoloC2DAJOhZjk0CNgBa
	 ZP3LuGpDPQVoBNrV8S13zWQGXPWRVBgpUiJXxu41qE1AdUxvy5J+6qqbE0IaMxAq+3nF7
	 QXvvlVfYf00NV7S4sYwjBM8T+zi92EhbRj+2mUSAvNTW0kiyQl9Jsof04LgyYbzCvshvM
	 3IZbfeeZdNy4zMwkAEkrpFc+t2Sq44yU7o9F2s+H7Q4PsuECo/LrbnaYOt/9HDetWAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=M8I2bf+W;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64623606A32F;
	Mon, 14 Dec 2026 13:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64623606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=M8I2bf+W
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9766E143D;
	Mon, 14 Dec 2026 05:11:46 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A177B3F632;
	Mon, 14 Dec 2026 05:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797253909; bh=QFdF6kTKfMpRz4FlaXF0bqdd3Ansi+pDS91tNFc+m74=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=M8I2bf+WnYF4oXtJIU/0i1o4wdXSF49KZo4nz0fVOp/sbRiyh4BlLkMKIYJJ/p4L9
	 DLdvSXD4cMIXpIDowYqbAqmaB9BYgJjeXEIhejlICed+zBdXomLm7DW4gib7e58g/t
	 dC+PJkpSRVcjEZJTE1OQRZMlNqMPNI3tE+gIFpsA=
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
Subject: [PATCH v11 12/14] powercap: arm_scmi: Create synthetic parent node for multi-instance
Date: Mon, 14 Dec 2026 13:10:50 +0000
Message-Id: <20261214131052.272954-13-philip.radford@arm.com>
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

An SCMI powercap instance may expose a hierarchy of domains, or even a
forest of multiple domain trees rooted at SCMI_POWERCAP_ROOT_ZONE_ID.
Those hierarchies are valid within the namespace of a single SCMI instance.

Currently, the powercap framework has no notion of SCMI instances. If root
domains from multiple SCMI instances are registered directly under the same
Linux powercap control type, the per-instance boundaries are lost and the
resulting Linux hierarchy becomes a merge of otherwise independent SCMI
topologies.

Add a synthetic top-level powercap zone per SCMI instance and register that
instance's SCMI root domains beneath it. This keeps each instance's SCMI
hierarchy grouped together.

Signed-off-by: Philip Radford <philip.radford@arm.com>
---
V10->V11
- integrated synthetic root with explicit kref lifetime handling
- allocates registered_zones with an extra level for synthetic root
- unregisterds synthetic root after child zones
- fixed synthetic-root probe error paths
- updated zone height calculation for synthetic parent
---
 drivers/powercap/arm_scmi_powercap.c | 104 ++++++++++++++++++++++++---
 1 file changed, 93 insertions(+), 11 deletions(-)

diff --git a/drivers/powercap/arm_scmi_powercap.c b/drivers/powercap/arm_scmi_powercap.c
index 0b72ddc689aa..b3c9c7247910 100644
--- a/drivers/powercap/arm_scmi_powercap.c
+++ b/drivers/powercap/arm_scmi_powercap.c
@@ -19,6 +19,9 @@
 #define to_scmi_powercap_zone(z)		\
 	container_of(z, struct scmi_powercap_zone, zone)
 
+#define to_scmi_powercap_root(z)		\
+	container_of(z, struct scmi_powercap_root, instance_root.zone)
+
 static const struct scmi_powercap_proto_ops *powercap_ops;
 
 struct scmi_powercap_zone {
@@ -42,6 +45,7 @@ struct scmi_powercap_root {
 	struct scmi_powercap_zone *spzones;
 	struct list_head *registered_zones;
 	struct list_head scmi_zones;
+	struct scmi_powercap_zone instance_root;
 };
 
 static void scmi_powercap_root_release(struct kref *kref)
@@ -430,18 +434,60 @@ static const struct powercap_zone_constraint_ops constraint_ops  = {
 	.get_name = scmi_powercap_get_name,
 };
 
+/*
+ * Multi-instance constraints to meet driver requirements due to the fact
+ * that full zone semantics aren't available for the synthetic zone.
+ */
+static int instance_root_release(struct powercap_zone *pz)
+{
+	struct scmi_powercap_root *pr = to_scmi_powercap_root(pz);
+
+	kref_put(&pr->kref, scmi_powercap_root_release);
+	return 0;
+}
+
+static int instance_root_get_power_uw(struct powercap_zone *pz, u64 *v)
+{
+	*v = 0;
+	return 0;
+}
+
+static int instance_root_set_constraint(struct powercap_zone *pz, int cid, u64 v)
+{
+	return -EOPNOTSUPP;
+}
+
+static int instance_root_get_constraint(struct powercap_zone *pz, int cid, u64 *v)
+{
+	return -EOPNOTSUPP;
+}
+
+static const struct powercap_zone_ops instance_root_ops = {
+	.get_max_power_range_uw = scmi_powercap_get_max_power_range_uw,
+	.get_power_uw = instance_root_get_power_uw,
+	.release = instance_root_release,
+};
+
+static const struct powercap_zone_constraint_ops instance_root_const_ops = {
+	.set_power_limit_uw = instance_root_set_constraint,
+	.get_power_limit_uw = instance_root_get_constraint,
+	.set_time_window_us = instance_root_set_constraint,
+	.get_time_window_us = instance_root_get_constraint,
+};
+
 static void scmi_powercap_unregister_all_zones(struct scmi_powercap_root *pr)
 {
 	int i;
 
 	/* Un-register children zones first starting from the leaves */
-	for (i = pr->num_zones - 1; i >= 0; i--) {
+	for (i = pr->num_zones; i >= 0; i--) {
 		if (!list_empty(&pr->registered_zones[i])) {
 			struct scmi_powercap_zone *spz;
 
 			list_for_each_entry(spz, &pr->registered_zones[i], node) {
 				if (!spz->registered)
 					continue;
+
 				spz->registered = false;
 				powercap_unregister_zone(scmi_top_pcntrl,
 							 &spz->zone);
@@ -450,13 +496,16 @@ static void scmi_powercap_unregister_all_zones(struct scmi_powercap_root *pr)
 	}
 }
 
-static inline unsigned int
-scmi_powercap_get_zone_height(struct scmi_powercap_zone *spz)
+static const char *scmi_powercap_parent_name(struct scmi_powercap_root *pr,
+					     struct scmi_powercap_zone *parent)
 {
-	if (spz->info->parent_id == SCMI_POWERCAP_ROOT_ZONE_ID)
-		return 0;
+	if (!parent)
+		return "ROOT";
 
-	return spz->spzones[spz->info->parent_id].height + 1;
+	if (parent == &pr->instance_root)
+		return "INSTANCE ROOT";
+
+	return parent->info->name;
 }
 
 static inline struct scmi_powercap_zone *
@@ -493,11 +542,11 @@ static int scmi_powercap_register_zone(struct scmi_powercap_root *pr,
 				   &zone_ops, nr_constraints, &constraint_ops);
 	if (!IS_ERR(z)) {
 		kref_get(&pr->kref);
-		spz->height = scmi_powercap_get_zone_height(spz);
+		spz->height = parent ? parent->height + 1 : 0;
 		spz->registered = true;
 		list_move(&spz->node, &pr->registered_zones[spz->height]);
 		dev_dbg(spz->dev, "Registered node %s - parent %s - height:%d\n",
-			spz->info->name, parent ? parent->info->name : "ROOT",
+			spz->info->name, scmi_powercap_parent_name(pr, parent),
 			spz->height);
 	} else {
 		list_del(&spz->node);
@@ -505,7 +554,7 @@ static int scmi_powercap_register_zone(struct scmi_powercap_root *pr,
 		dev_err(spz->dev,
 			"Error registering node:%s - parent:%s - h:%d - ret:%d\n",
 			spz->info->name,
-			parent ? parent->info->name : "ROOT",
+			scmi_powercap_parent_name(pr, parent),
 			spz->height, ret);
 	}
 
@@ -564,6 +613,8 @@ static int scmi_zones_register(struct device *dev,
 		struct scmi_powercap_zone *parent;
 
 		parent = scmi_powercap_get_parent_zone(spz);
+		if (!parent)
+			parent = &pr->instance_root;
 		if (parent && !parent->registered) {
 			zones_stack[sp++] = spz;
 			spz = parent;
@@ -604,8 +655,11 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 	int ret, i;
 	struct scmi_powercap_root *pr;
 	struct scmi_powercap_zone *spz;
+	struct scmi_powercap_zone *ir;
 	struct scmi_protocol_handle *ph;
 	struct device *dev = &sdev->dev;
+	char *instance_name;
+	struct powercap_zone *z;
 
 	if (!sdev->handle)
 		return -ENODEV;
@@ -636,7 +690,7 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 	}
 
 	/* Allocate for worst possible scenario of maximum tree height. */
-	pr->registered_zones = kcalloc(pr->num_zones,
+	pr->registered_zones = kcalloc(pr->num_zones + 1,
 				       sizeof(*pr->registered_zones),
 				       GFP_KERNEL);
 	if (!pr->registered_zones) {
@@ -644,6 +698,9 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 		goto err_put_root;
 	}
 
+	for (i = 0; i <= pr->num_zones; i++)
+		INIT_LIST_HEAD(&pr->registered_zones[i]);
+
 	INIT_LIST_HEAD(&pr->scmi_zones);
 
 	for (i = 0, spz = pr->spzones; i < pr->num_zones; i++, spz++) {
@@ -659,7 +716,6 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 		spz->root = pr;
 		spz->spzones = pr->spzones;
 		INIT_LIST_HEAD(&spz->node);
-		INIT_LIST_HEAD(&pr->registered_zones[i]);
 
 		list_add_tail(&spz->node, &pr->scmi_zones);
 		/*
@@ -677,6 +733,32 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 		}
 	}
 
+	ir = &pr->instance_root;
+	ir->dev = dev;
+	ir->root = pr;
+	ir->spzones = pr->spzones;
+	INIT_LIST_HEAD(&ir->node);
+	instance_name = devm_kasprintf(dev, GFP_KERNEL, "instance_%s", dev_name(dev));
+	if (!instance_name) {
+		ret = -ENOMEM;
+		goto err_put_root;
+	}
+
+	z = powercap_register_zone(&ir->zone, scmi_top_pcntrl,
+				   instance_name, NULL, &instance_root_ops, 0,
+				   &instance_root_const_ops);
+
+	if (IS_ERR(z)) {
+		ret = PTR_ERR(z);
+		dev_err(dev, "Failed to register synthetic instance root: %d\n", ret);
+		goto err_put_root;
+	}
+
+	kref_get(&pr->kref);
+	ir->registered = true;
+	ir->height = 0;
+	list_add_tail(&ir->node, &pr->registered_zones[0]);
+
 	/*
 	 * Scan array of retrieved SCMI powercap domains and register them
 	 * recursively starting from the root domains.
-- 
2.34.1

