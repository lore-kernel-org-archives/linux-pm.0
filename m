Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796119739;
	b=1XXLeIX73CbmiHVpfEzOuNaUaRqGMocQOhokmF8x5GcPHLlYjhbte1YhgMAllMtX1G+I
	 wjq1lsxKEllvDVXR47Cadp+1dq13tjhYLj9+XE1SXJz3qymtKi2VWuYaVB39CTb5B7+UY
	 PxJJtZ+YHBPfSON1L1CRz4cxFmWBbvc/aACviurpSYMk6nxBtEnAn8GZFTvkiV6wYD045
	 vETtWyF4EJX9sNtA/osaPFFBJz+v+XNuv+te0t3+6Bt9QhVUZgnpFVzT7cLLduJr56jHT
	 UQqohJS9d45ber/GMaOtlEE2vEdKSLmGZ5EHi9Rn1IsEdJ2I4jKhpjlUnRl/j6pK4lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119739;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iQvgJk4lTS+uzDzBtxJF9kDzwD7GDDG/0plxpYo9sBY=;
	b=tti11UV4+r2iS6TEe9XrHm/kjmvpjev6/jlFnSY/6ycmbJ7wa+iis5UdZSWD6BKr8hsa
	 sDQ+fC05ePbfyK7yC6vjOLlsI0nCaDj3QQZ4VPSS7SiHkz2/hE9NTkFDf+20kAIDq1vek
	 CSaotZ8tNRn6Dov4qNFi2fYhsTmW/o46iE9OBcde//Uz2ffZLLfB3gPoRlSYBWU5D7jQ/
	 sGWvGK1hGO+4SFWFiD8db03M8cQsKCrb9MgDnj+gSQfmLVX4/bwSw4lUD+2lugnkVy49u
	 TS/v8M/GtpANsIkU5qz3+yozJ+N0UjWnE13B1gyfJWWlgjmxpyxmU7kuqaDvR4ekQAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGdcBFi3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 171EA606A31A;
	Tue,  1 Dec 2026 10:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGdcBFi3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796119738;
	b=Ni2Dmu0tlZCNN0IdpK3nGEiX+mtLKhY+FJAjaye4d7Qff7yp5T/SE4lzy1ktY3IvlPDg
	 IQYKwRNH8r+flZdItS+6/BzzSesGPIwjW5cE/0OpyMZrvct78NNvHfmi1DrWQLV83YQlK
	 TGrZ2i3vkXgyzdURYers0PKwJFmHMTdJweVkN+ai2yXcMzi7q4cOPEOcD8CWWx9du/j8O
	 RVTykO9ZZoYC71Wd0gl7khUI8HMlW9Igc7RX3k/oxXV8CZpDmTa18kPujfUBQX+wz7qnM
	 0mukxdW7UqfnqV7ga3qG48AUyTUec6m4qCpWt4RVaBgQjB1FNXAFv4oLChdlv+lBf4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796119738;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iQvgJk4lTS+uzDzBtxJF9kDzwD7GDDG/0plxpYo9sBY=;
	b=GbaAyV8jhpbohIAOVNrrZBfdQlqNIUiLco3BY6Ck8S6dcFuBvOk6XUJLP3SK6Ka+3sfu
	 81UcElLfosyNmQdZIJjM0Rzhrg7laKYCEMYN9O95FemXzkVNRvToo4SCt9aeXDtRlOZ9Q
	 lwqa1HkN8v/o9dVQQUp6WObg6UTpgQTfl3BnWd0UnN3fOUDNopVLGzHzcAzAPl4wp+oxa
	 Ukyo9DgMZ0b0jb7YauiYk2/p/jeKc/1g5j+krHcj61VKxlSrgNS85+/nLg8fglXJf87to
	 hcfsls9mmckFLCM5mDdL8MHPwM30bp8z2QkWhtjFYUSpA8C4MMEtQHD3uEovONRx6Nw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 214501F00899;
	Tue,  1 Dec 2026 10:08:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796119738;
	bh=iQvgJk4lTS+uzDzBtxJF9kDzwD7GDDG/0plxpYo9sBY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=bGdcBFi3KZRVdJuDzDy/zQUCj1XH8Ea2IByoGjx/wVs1dpCrObBMlxqJz9YfQUpvU
	 ZppVIvE+158M937AaLH5EZAnLH7eauc1tsSHl8xG0XSj8PqqtcgViFe3/Ft4pyrRdG
	 OlEaU4eMEVhRnKPTtfL2sziYnQLrOyCTzw95g1kl2lJcCOL3ZXz8qDgazTzg5EzYdE
	 SD0gn+gVsspYLLc0pTNJVtjUglbY90UuQLfrrXwnl1IcJ1UCcTHDdGKuw+kflmbo9a
	 9fin5qqwmr6yNm/4RricgVjJGFnm2bWAMTAyXqdwvTa1P+NLP/Bt3+X3mnFhy0vnZv
	 UpO7XhJongzLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A74E94EC9E;
	Tue,  1 Dec 2026 10:08:47 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 10:08:48 +0000
Subject: [PATCH] PM / devfreq: passive: Use the parent's frequency in
 update_devfreq()
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-devfreq-passive-freq0-v1-1-e5e770518abc@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6CMBBG4Vchs2aSXgSir0JcVPirwwKxo40J4
 d0tsvwW56ykSAKlS7VSQhaV51xg64qGR5jvYBmLyRnXWusNj8gx4cVLUJUM3mG4a73z9hTOPjZ
 U2iUhyvf/7a+H9XObMLz3GW3bDwT9kvJ5AAAA
X-Change-ID: 20261130-devfreq-passive-freq0-7632314a93f5
To: MyungJoo Ham <myungjoo.ham@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796119727; l=3797;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=uB8Rd6gISPtJ/noBGvai63w1BSGasILNPze8lHpJk18=;
 b=L2vfTQcKWvu9Kk2tBWDphXnb4u5KhMH/w8KYB1GKZac0+g9seUKgQQQpyePcRhTEm68bLZJyp
 E3dcytiViJBAB+jiJNzC8qnEbv0UD4Tv+3x1aWzEqicNGg5ZOZeCtkP
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

update_devfreq() calls the passive governor with freq 0, so a PM QoS,
sysfs min/max or OPP change on a passive device with a devfreq parent
sets it as if the parent ran at its lowest OPP.

Remember the parent's frequency from its transition notifier and use
it when freq is 0.

Fixes: 996133119f57 ("PM / devfreq: Add new passive governor")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
KUnit, qemu arm64 (KASAN, lockdep): a QoS change keeps the child at the
parent's frequency; unpatched it drops to the lowest OPP. No hardware test.

Claude (Anthropic) wrote the code and commit message; I reviewed both.
---
 drivers/devfreq/governor_passive.c | 22 ++++++++++++++++++++--
 include/linux/devfreq.h            |  2 ++
 2 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/devfreq/governor_passive.c b/drivers/devfreq/governor_passive.c
index d7feecd900f1..b0d2c788c29e 100644
--- a/drivers/devfreq/governor_passive.c
+++ b/drivers/devfreq/governor_passive.c
@@ -161,6 +161,10 @@ static int get_target_freq_with_devfreq(struct devfreq *devfreq,
 	unsigned long child_freq = ULONG_MAX;
 	int i, count;
 
+	/* update_devfreq() passes 0 */
+	if (!*freq)
+		*freq = p_data->parent_freq;
+
 	/* Get target freq via required opps */
 	child_freq = get_target_freq_by_required_opp(parent_devfreq->dev.parent,
 						parent_devfreq->opp_table,
@@ -372,11 +376,14 @@ static int devfreq_passive_notifier_call(struct notifier_block *nb,
 	mutex_lock_nested(&devfreq->lock, SINGLE_DEPTH_NESTING);
 	switch (event) {
 	case DEVFREQ_PRECHANGE:
-		if (parent->previous_freq > freq)
+		if (parent->previous_freq > freq) {
+			data->parent_freq = freq;
 			ret = devfreq_update_target(devfreq, freq);
+		}
 
 		break;
 	case DEVFREQ_POSTCHANGE:
+		data->parent_freq = freq;
 		if (parent->previous_freq < freq)
 			ret = devfreq_update_target(devfreq, freq);
 		break;
@@ -406,12 +413,23 @@ static int devfreq_passive_register_notifier(struct devfreq *devfreq)
 			= (struct devfreq_passive_data *)devfreq->data;
 	struct devfreq *parent = (struct devfreq *)p_data->parent;
 	struct notifier_block *nb = &p_data->nb;
+	int ret;
 
 	if (!parent)
 		return -EPROBE_DEFER;
 
 	nb->notifier_call = devfreq_passive_notifier_call;
-	return devfreq_register_notifier(parent, nb, DEVFREQ_TRANSITION_NOTIFIER);
+	ret = devfreq_register_notifier(parent, nb, DEVFREQ_TRANSITION_NOTIFIER);
+	if (ret)
+		return ret;
+
+	mutex_lock(&parent->lock);
+	mutex_lock_nested(&devfreq->lock, SINGLE_DEPTH_NESTING);
+	p_data->parent_freq = parent->previous_freq;
+	mutex_unlock(&devfreq->lock);
+	mutex_unlock(&parent->lock);
+
+	return 0;
 }
 
 static int devfreq_passive_event_handler(struct devfreq *devfreq,
diff --git a/include/linux/devfreq.h b/include/linux/devfreq.h
index 809ef29b9af5..df53adda9951 100644
--- a/include/linux/devfreq.h
+++ b/include/linux/devfreq.h
@@ -322,6 +322,7 @@ enum devfreq_parent_dev_type {
  * @nb:			the notifier block for DEVFREQ_TRANSITION_NOTIFIER or
  *			CPUFREQ_TRANSITION_NOTIFIER list.
  * @cpu_data_list:	the list of cpu frequency data for all cpufreq_policy.
+ * @parent_freq:	the last frequency of the parent devfreq device.
  *
  * The devfreq_passive_data have to set the devfreq instance of parent
  * device with governors except for the passive governor. But, don't need to
@@ -342,6 +343,7 @@ struct devfreq_passive_data {
 	struct devfreq *this;
 	struct notifier_block nb;
 	struct list_head cpu_data_list;
+	unsigned long parent_freq;
 };
 
 #if !defined(CONFIG_PM_DEVFREQ)

---
base-commit: e7c25197980f6edcf38a8167996eb4626a0a5c0d
change-id: 20261130-devfreq-passive-freq0-7632314a93f5

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


