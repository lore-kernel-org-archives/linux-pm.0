Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253916;
	b=HkMsEwd1bLHGsn2J06PhFoZI42zN0rcB90RU3o9X0btPJBtYQ8QJByEYcAirm6BHW8de
	 IqxPn3SlHiwcExgzLoWrMp+PJUe1T95OKypS9I9PIATDlEa11Abqfw5q7Jeo1BVnv5cCZ
	 0SSe04S9eAZV9vPdQXCjc5TojdzzYGoVNVpig9qPuhRFOFZk+RCqqKipAJJiTyeuVNU6y
	 PXawDRFdn6p9+9iLyFAhaMtzXY5thbYPUlgjoQBxN/aqlRHyZGAavLH0j9es/JwfiuO6A
	 Xqgg61J3355bBHUWkFl36QutCzwykc6iu87qhl2FsMJWwNALmsWUQ5GVFUnU1fmzHbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253916;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7iVIIB3NKANeKx49SkW1Yyf7EYMUvpqpWfun2oc+XPE=;
	b=SfVo5MDFvh+BDg/QPbQYVXdNShYx3fkf262FvGmPZMncXxImB5RpxuXxcE5iILxIa8E8
	 /MaUAhzBJTtT6zCSHSKg+uGEbvMDC+A7Vkc8JifO8PfepFidkQaD92OohnAZZMDpRIMU0
	 dDNTLug/dZ2c+Jc5RumIPMQavLVen8IxRhbSe1CQFz/JLExdLq9JTfB9iVrwjKCFkpDiN
	 wK6bpmySBOj7yv7C/cb2TTPxHjX8AoKFIR9F1THOP5JU3FvtsKkkK0VLFOYG3zpYOICID
	 oVQbTZC76Mos4I+k0dbqZvhAdo2LBZzUsDSl8fuR5vaV4I39kbPHc5G8bhih1Q+Vu7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=P1Ralurf;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E118B60A2625;
	Mon, 14 Dec 2026 13:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E118B60A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=P1Ralurf
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A2B591476;
	Mon, 14 Dec 2026 05:11:52 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id AB30F3F632;
	Mon, 14 Dec 2026 05:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797253915; bh=/9qUpuVnzjWJoWejrSHv4/ckHRHmISBh2Mw008NLn7Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=P1RalurfbgX0lJSqEBKZQ6M88E6WOAfz3f+eLc/HHE3t8BHJ62+wFyIxL+z7o8ng+
	 D7J86+9FAOMBkhOT6kAggwDy9U0Fl/s3nY9S0Wq/OlziBstir46X/zzFfccBEyRscc
	 zfefCCqDCgu7BsyoEIIeDQ/aU52eBFfoS74/MFBs=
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
Subject: [PATCH v11 14/14] powercap: arm_scmi: Synthetic zone enable/disable
Date: Mon, 14 Dec 2026 13:10:52 +0000
Message-Id: <20261214131052.272954-15-philip.radford@arm.com>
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

The synthetic instance root controls the same set of top-level SCMI domains
handled by the control-type enable/disable callbacks.

Add synthetic zone enabled callbacks that apply the requested state to the
instance's top-level SCMI domains using per-zone state snapshots and rollback
on failure.

Signed-off-by: Philip Radford <philip.radford@arm.com>
---
V10->V11
- added ready/remove state to reject sythetic-root enable operations during
  probe and remove
- allocate synthetic-root enable state array by pr->num_zones
V9->V10
- add synthetic-root enable helper with per-zone state snapshot and roolback
- abort synthetic-root enables writes if any root child zone is not configurable
- restore each changed child zone to its previous state on failure
---
 drivers/powercap/arm_scmi_powercap.c | 115 +++++++++++++++++++++++++++
 1 file changed, 115 insertions(+)

diff --git a/drivers/powercap/arm_scmi_powercap.c b/drivers/powercap/arm_scmi_powercap.c
index 5a2f8c3b9f17..0b1fba70f826 100644
--- a/drivers/powercap/arm_scmi_powercap.c
+++ b/drivers/powercap/arm_scmi_powercap.c
@@ -38,6 +38,8 @@ struct scmi_powercap_zone {
 };
 
 struct scmi_powercap_root {
+	bool ready;
+	bool removing;
 	struct kref kref;
 	unsigned int num_zones;
 	bool enabled;
@@ -501,10 +503,119 @@ static int instance_root_get_constraint(struct powercap_zone *pz, int cid, u64 *
 	return -EOPNOTSUPP;
 }
 
+static int scmi_powercap_set_root_children_enable_state(struct scmi_powercap_root *pr,
+							bool mode)
+{
+	struct scmi_powercap_zone_state *states;
+	struct scmi_powercap_zone *spz;
+	int nr_states = 0;
+	int i, ret = 0;
+
+	states = kcalloc(pr->num_zones, sizeof(*states), GFP_KERNEL);
+	if (!states)
+		return -ENOMEM;
+
+	for (i = 0; i < pr->num_zones; i++) {
+		spz = &pr->spzones[i];
+
+		if (!scmi_powercap_is_control_type_child(spz))
+			continue;
+
+		if (!spz->info->cpli[0].cap_config) {
+			ret = -EOPNOTSUPP;
+			goto out_free;
+		}
+
+		states[nr_states].spz = spz;
+
+		ret = powercap_ops->cap_enable_get(spz->ph, spz->info->id,
+						   &states[nr_states].prev_enabled);
+
+		if (ret)
+			goto out_free;
+
+		nr_states++;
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
+			goto revert;
+
+		states[i].changed = true;
+	}
+
+	pr->enabled = mode;
+	goto out_free;
+
+revert:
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
+out_free:
+	kfree(states);
+	return ret;
+}
+
+static int instance_root_set_enable(struct powercap_zone *pz, bool mode)
+{
+	struct scmi_powercap_root *pr = to_scmi_powercap_root(pz);
+	int ret;
+
+	mutex_lock(&scmi_powercap_roots_lock);
+	if (!pr->ready || pr->removing) {
+		ret = -EBUSY;
+		goto out_unlock;
+	}
+
+	ret = scmi_powercap_set_root_children_enable_state(pr, mode);
+
+out_unlock:
+	mutex_unlock(&scmi_powercap_roots_lock);
+	return ret;
+}
+
+static int instance_root_get_enable(struct powercap_zone *pz, bool *mode)
+{
+	struct scmi_powercap_root *pr = to_scmi_powercap_root(pz);
+	int ret;
+
+	if (!mode)
+		return -EINVAL;
+
+	mutex_lock(&scmi_powercap_roots_lock);
+
+	if (!pr->ready || pr->removing) {
+		ret = -EBUSY;
+		goto out_unlock;
+	}
+	ret = scmi_powercap_read_root_children_enable_state(pr, mode);
+	if (!ret)
+		pr->enabled = *mode;
+
+out_unlock:
+	mutex_unlock(&scmi_powercap_roots_lock);
+	return ret;
+}
+
 static const struct powercap_zone_ops instance_root_ops = {
 	.get_max_power_range_uw = scmi_powercap_get_max_power_range_uw,
 	.get_power_uw = instance_root_get_power_uw,
 	.release = instance_root_release,
+	.set_enable = instance_root_set_enable,
+	.get_enable = instance_root_get_enable,
 };
 
 static const struct powercap_zone_constraint_ops instance_root_const_ops = {
@@ -814,6 +925,8 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 	if (ret)
 		goto err_unlock_unregister;
 
+	pr->ready = true;
+
 	list_add_tail(&pr->node, &scmi_powercap_roots);
 	mutex_unlock(&scmi_powercap_roots_lock);
 
@@ -835,6 +948,8 @@ static void scmi_powercap_remove(struct scmi_device *sdev)
 	struct scmi_powercap_root *pr = dev_get_drvdata(dev);
 
 	mutex_lock(&scmi_powercap_roots_lock);
+	pr->removing = true;
+	pr->ready = false;
 	list_del(&pr->node);
 	scmi_powercap_unregister_all_zones(pr);
 	mutex_unlock(&scmi_powercap_roots_lock);
-- 
2.34.1

