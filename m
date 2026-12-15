Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327396;
	b=25zv/RDYefI0+xXipUCT0aUrtsE6yQ4TWo1w+JZywFNqRgxJWcMeKXFTf0pgNc6Xw9BD
	 UZ0lT6SNu6e6KHaV0CUmMJwIAzw9pWwvd3578ZYLh+5XJTV8n7msyZD4ScKkNR3J2BNiq
	 UZ3Z56N8x15YEpZaygzdBCUJMz89jOpkv22VwI7TOT3d356U08PXtrTojvKAHI+8Zw1Gj
	 DvuZhqCaNRa8W0caLkMFyRRpUjI67iV2jaJWcOWK1Vw5Ld2yPkp8jAC4vJzW3UVOQSu5c
	 p7TargyksXKMIHVjLYLiAh/KE5zyVoNuGahkkRnpseT8+ytBaGT7Ob/6WbG5HdWPHGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327396;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u9P1vAnSEVorYKc9OYxBq1YjCDDurz3KtHIRBTyQXyQ=;
	b=uIOQbo+h5y0gBxqmroRE5ktrGDT44a+rOJlbmBaHPyUfd4d1w5ibmNx1muueNnpsSAmE
	 8ZQmA9VQ8nCKfW7LOUVDDcrf1hX23qFv5ZlGxma5T9G45/5zO5a497Vlm90ML4N6d4sO2
	 j6F94rbHpkQUK1vgTdXZ9//CXrHvvzgT9aiDEeGsZAH2Bk82oxGOHGt5vuQfsc/sgIYS5
	 ZWQNi6TavpPpLpaBrFdFX1pBhw1Xpj3yMyJ9blx3su9d9ociqlXEQaipeLYcVGGx5hY0d
	 rQLs2DjztWsWXTp4mucg/zV3ZUDMWnTkXIkNhxSyq1tkwsMzWaSWuqYmvFGb423zMrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YWgukT+V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fYZBRG30;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 281D6606A31D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 281D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YWgukT+V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fYZBRG30
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9LABl726361
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:36:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=u9P1vAnSEVo
	rYKc9OYxBq1YjCDDurz3KtHIRBTyQXyQ=; b=YWgukT+VKhxgJCn+NEcU/je8jOE
	uy6rysAkTf+wugoqO9EImPoYRz7sLnyyZa4F7QNhnob9mCe6xXK1zB/RM4Ko9Ij8
	RgdLO6i+QdGrQHD3Wg9RU9Ud8YxKCTzY1A2QScJcEG1rJQdvB8yCbPryFoSV4rJz
	6wug6n2RO3hbc2G/4MspyymodzJ6hZmAtriBK6/jo3pxUcsYNDG2X45qr2k3qcwj
	RqB4+vAcyy+H6SxI4UwPxpPk+vlLf1CAjE7G2ECbhWawxbPVxrPzwamg6ex13KWe
	NBWVehdc76ipuOjAc87d+4CbStEz3Rlld4Xke+Wj/t07To+qHDp2UXCKM2w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhsx5a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:36:33 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dbf67a45dso6115111cf.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 01:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327384; x=1797932184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u9P1vAnSEVorYKc9OYxBq1YjCDDurz3KtHIRBTyQXyQ=;
        b=fYZBRG30CjDVH1DNQK+F0JKBm55FZoZQxUCrIsOeZ9WJMC75TLwJJAlFSxvOGtz29S
         DHCcffhgUprKHl3jyaX5txeAOxuNoiVBRT/tfxtCSL22IK4qnwrYJA519nMuSt4eLrWq
         HxP9iGkkUQmyxhlK6+7rc3wvUm8L0GWW+y3i52eXTIY1pmpnsUXI9KXpc1eiJLqzOrVV
         HmejoT2t/n1QqHh/YVkvSHN18zZa06lignBM5OnWCkoeSMsw5zaTDyQJaUs2GjhE8ShP
         Pj2OZl4iXOW4ZHzGLKLD2XoVFlQcU63JtBcxizoEbTos9N6aeWJJc+HQLCqPS0s3+kcP
         qhxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327384; x=1797932184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u9P1vAnSEVorYKc9OYxBq1YjCDDurz3KtHIRBTyQXyQ=;
        b=zwwvP8b/RkyLSRl4ZXS+Nh92CTUHWsd2iT84J0ctjUxi0emC1xzyisbxwlKGuvk9HD
         P7wLR5GMd7FnKo6R4N111f5MDFSLqPZ9w1d8buBh7QR7NrlYEb97W2hv+IA2BOedVC3/
         wY3T/mcBrq4cM9LWsgxVopeyC+MDcGNN99zeKdu8V2wtwBmDvGXNLkbKoJ4Mb7b9cBsI
         OJaloCx4uFk1RznB3wKecBQofDX6obFOwRCLN3+jg81tB13tNe78J2UdcxNVMUHuO5Oy
         sdJ6odjy/mCBR8TjMmPwXimEsX/21JEldUEz8wSpMLLKmczLsWX81BlFnqXqDv/fVFw6
         Y4EA==
X-Forwarded-Encrypted: i=1; AL+hErFuiS7AfB++/YjHpri1XRI/4Za4L1jcsYjsveAKEPMalgrxZZ2mqb58HqMew4QidGNWJHhYuNtLbQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9cOKaueZEgwOYqcnpPlCsQ1X2Tlwv6dv+OU2KQ+ue7nXckR6cQ
	bgHmViw1jUEW/VY0z947UvIO+ns+l2UBoVI08TCuG7ttww1jKEX2QXMAd6cC8+8QIzdGNupnA6s
	poNwbVjmY8jXa3phSDv5DFsSpji5c7SKCZQShGI15gODYW8DoZdPIZ7Rmu20mIg==
X-Gm-Gg: AZFdTZcxuKfn1CEt8sLsRLwpXqQskTuRvlfAK6Yf/FlSRbM/7ZKIEtLTLLou2dIjRkp
	ud7UV7XGVeifhIf0//7M1fy1fy/OKqeaNj9yF459HAEkkHWKvxMumiKm1yHgWnjtmysTZpE3mJr
	MG/HIQIv9z5HC9+b2LE/QpscSP6HqliblUe9VtPLUdoyc8y7syrSVd5eudAHR+slrsDgNrui9xZ
	3ivXS0SRGexQBP+CkID65bt52FLCUXl0myGNX/eJF0Rq5YSbm8qTiorlC+hjlcmoaPh+puGa3ip
	RU32QKWJDb7vrLfPIFMSXMgmPngGD+VZciyMRhyBGTZd6PrJ/HFuKXflBxvfdrCOO+xHSJMa+Cc
	kXYQ7JCA/tbpwXQzIuskBNS0LNy2FhlLllS/o9+XyZn1bdq8FFwwMUjzjHJBpjE79EFMxlOstQg
	==
X-Received: by 2002:ac8:5706:0:b0:55d:36ca:3d59 with SMTP id d75a77b69052e-55eab57f10dmr178625191cf.12.1797327384095;
        Tue, 15 Dec 2026 01:36:24 -0800 (PST)
X-Received: by 2002:ac8:5706:0:b0:55d:36ca:3d59 with SMTP id d75a77b69052e-55eab57f10dmr178624831cf.12.1797327383486;
        Tue, 15 Dec 2026 01:36:23 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d72bbsm37022966b.83.2026.12.15.01.36.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:36:22 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, linux-pm@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH 1/2] interconnect: core: Add an optional commit callback
Date: Tue, 15 Dec 2026 11:36:19 +0200
Message-Id: <20261215093620.3244788-2-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
References: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX69qAy4YIOlmH
 ChUiCBfPVBduJzkhCGKmPWnlDXzHtHk5NdpAc1IJEKB9DH4d4/t+t3skCzhY2S7hcoHDWubF2lT
 HslU5nISFsYpuYFXESIVEEpYROgQIFTfdVoNNsBPDbYcDltZPILSWDDwaVu1A4c16u3BIq5KoeE
 NuBD8YbJnr3l3kO7tAMuVf+X/HMYN5CZZw64fBBZUBlrTsRnkojpLYDWesoQ8CUFO0Or47P28tR
 xgAfIDgknjypEbP91LeDhvWIRYn6VhBrJi3w76jfu1FRekwFW1StCPtFUQM0gGH7RstXUuZmfUX
 +K+6KaPbQVJmRwY7cd/KjoMupNwOD5ABFT3jZcpWyUMTCLwcVrHTgbTAeHjMK1W6XENw2Ft+HUA
 YvmlcVmVm217SaOmCIKK3Cqi5vC1cgzeb3owMZV/vVPTnLDwFWU87qzNow44yp+cjf/hPjHWm4R
 rq3AGA0iMEhP9kl42+w==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b210a22 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=rkxegJjd5JgyhcbpUhkA:9 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: VX1pOMiXSrnuYky5KySqZ33V4UHGbjZs
X-Proofpoint-GUID: VX1pOMiXSrnuYky5KySqZ33V4UHGbjZs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX9zBCPiACSFPz
 JP2/BSvdJ/r8b4sEAZHFxnncNL/TcYTAkYcQo+qYThR4f5ArdB4nKvfg0PJzY9IPcVcinnAMZfK
 Sl6vsBgYtDDLKKQsDDb+NPIYU2oyGUQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150038

set() is called with icc_bw_lock held, and icc_bw_lock may be taken
during memory reclaim. A provider that calls the clk or OPP framework
from set() creates a circular locking dependency, because these
frameworks allocate memory under their own locks.

Add an optional commit() callback. A provider with commit() records
the new state in set(), and commit() applies it without icc_bw_lock
held. The core calls commit() from icc_set_bw(), icc_node_add() and
icc_sync_state() for each provider whose set() succeeded.

commit() runs under a new icc_commit_lock, so the bandwidth values do
not change while it runs. The lock is taken only for providers with
commit(), and paths with such a provider must not be used from memory
reclaim. If commit() fails, icc_set_bw() restores the previous
request.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 drivers/interconnect/core.c           | 92 ++++++++++++++++++++++++++-
 include/linux/interconnect-provider.h |  9 +++
 2 files changed, 98 insertions(+), 3 deletions(-)

diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
index 802f07e806d5..4a88c8c298e2 100644
--- a/drivers/interconnect/core.c
+++ b/drivers/interconnect/core.c
@@ -31,6 +31,7 @@ static int providers_count;
 static bool synced_state;
 static DEFINE_MUTEX(icc_lock);
 static DEFINE_MUTEX(icc_bw_lock);
+static DEFINE_MUTEX(icc_commit_lock);
 static struct dentry *icc_debugfs_dir;
 
 static void icc_summary_show_one(struct seq_file *s, struct icc_node *n)
@@ -301,6 +302,26 @@ static int aggregate_requests(struct icc_node *node)
 	return 0;
 }
 
+static int icc_provider_set(struct icc_provider *p, struct icc_node *src, struct icc_node *dst)
+{
+	int ret = p->set(src, dst);
+
+	if (!ret && p->commit)
+		p->commit_pending = true;
+
+	return ret;
+}
+
+static int icc_provider_commit(struct icc_provider *p)
+{
+	if (!p->commit_pending)
+		return 0;
+
+	p->commit_pending = false;
+
+	return p->commit(p);
+}
+
 static int apply_constraints(struct icc_path *path)
 {
 	struct icc_node *next, *prev = NULL;
@@ -319,7 +340,7 @@ static int apply_constraints(struct icc_path *path)
 		}
 
 		/* set the constraints */
-		ret = p->set(prev, next);
+		ret = icc_provider_set(p, prev, next);
 		if (ret)
 			goto out;
 
@@ -708,6 +729,32 @@ const char *icc_get_name(struct icc_path *path)
 }
 EXPORT_SYMBOL_GPL(icc_get_name);
 
+static bool icc_path_has_commit(struct icc_path *path)
+{
+	size_t i;
+
+	for (i = 0; i < path->num_nodes; i++)
+		if (path->reqs[i].node->provider->commit)
+			return true;
+
+	return false;
+}
+
+static int icc_path_commit(struct icc_path *path)
+{
+	int ret = 0;
+	size_t i;
+	int err;
+
+	for (i = 0; i < path->num_nodes; i++) {
+		err = icc_provider_commit(path->reqs[i].node->provider);
+		if (err && !ret)
+			ret = err;
+	}
+
+	return ret;
+}
+
 /**
  * icc_set_bw() - set bandwidth constraints on an interconnect path
  * @path: interconnect path
@@ -718,6 +765,7 @@ EXPORT_SYMBOL_GPL(icc_get_name);
  * in terms of bandwidth for a previously requested path between two endpoints.
  * The requests are aggregated and each node is updated accordingly. The entire
  * path is locked by a mutex to ensure that the set() is completed.
+ * commit() is called after set() under a separate mutex, without this mutex held.
  * The @path can be NULL when the "interconnects" DT properties is missing,
  * which will mean that no constraints will be set.
  *
@@ -727,6 +775,7 @@ int icc_set_bw(struct icc_path *path, u32 avg_bw, u32 peak_bw)
 {
 	struct icc_node *node;
 	u32 old_avg, old_peak;
+	bool commit;
 	size_t i;
 	int ret;
 
@@ -736,6 +785,10 @@ int icc_set_bw(struct icc_path *path, u32 avg_bw, u32 peak_bw)
 	if (WARN_ON(IS_ERR(path) || !path->num_nodes))
 		return -EINVAL;
 
+	commit = icc_path_has_commit(path);
+	if (commit)
+		mutex_lock(&icc_commit_lock);
+
 	mutex_lock(&icc_bw_lock);
 
 	old_avg = path->reqs[0].avg_bw;
@@ -755,6 +808,11 @@ int icc_set_bw(struct icc_path *path, u32 avg_bw, u32 peak_bw)
 	}
 
 	ret = apply_constraints(path);
+	if (!ret && commit) {
+		mutex_unlock(&icc_bw_lock);
+		ret = icc_path_commit(path);
+		mutex_lock(&icc_bw_lock);
+	}
 	if (ret) {
 		pr_debug("interconnect: error applying constraints (%d)\n",
 			 ret);
@@ -770,6 +828,11 @@ int icc_set_bw(struct icc_path *path, u32 avg_bw, u32 peak_bw)
 
 	mutex_unlock(&icc_bw_lock);
 
+	if (commit) {
+		icc_path_commit(path);
+		mutex_unlock(&icc_commit_lock);
+	}
+
 	trace_icc_set_bw_end(path, ret);
 
 	return ret;
@@ -1100,10 +1163,14 @@ EXPORT_SYMBOL_GPL(icc_link_create);
  */
 void icc_node_add(struct icc_node *node, struct icc_provider *provider)
 {
+	bool commit = provider->commit;
+
 	if (WARN_ON(node->provider))
 		return;
 
 	mutex_lock(&icc_lock);
+	if (commit)
+		mutex_lock(&icc_commit_lock);
 	mutex_lock(&icc_bw_lock);
 
 	node->provider = provider;
@@ -1127,13 +1194,21 @@ void icc_node_add(struct icc_node *node, struct icc_provider *provider)
 			provider->aggregate(node, 0, node->init_avg, node->init_peak,
 					    &node->avg_bw, &node->peak_bw);
 		if (provider->set)
-			provider->set(node, node);
+			icc_provider_set(provider, node, node);
+	}
+
+	if (commit) {
+		mutex_unlock(&icc_bw_lock);
+		icc_provider_commit(provider);
+		mutex_lock(&icc_bw_lock);
 	}
 
 	node->avg_bw = 0;
 	node->peak_bw = 0;
 
 	mutex_unlock(&icc_bw_lock);
+	if (commit)
+		mutex_unlock(&icc_commit_lock);
 	mutex_unlock(&icc_lock);
 }
 EXPORT_SYMBOL_GPL(icc_node_add);
@@ -1250,6 +1325,7 @@ static int of_count_icc_providers(struct device_node *np)
 void icc_sync_state(struct device *dev)
 {
 	struct icc_provider *p;
+	bool commit = false;
 	struct icc_node *n;
 	static int count;
 
@@ -1259,6 +1335,11 @@ void icc_sync_state(struct device *dev)
 		return;
 
 	mutex_lock(&icc_lock);
+	list_for_each_entry(p, &icc_providers, provider_list)
+		if (p->commit)
+			commit = true;
+	if (commit)
+		mutex_lock(&icc_commit_lock);
 	mutex_lock(&icc_bw_lock);
 	synced_state = true;
 	list_for_each_entry(p, &icc_providers, provider_list) {
@@ -1268,11 +1349,16 @@ void icc_sync_state(struct device *dev)
 				n->init_avg = 0;
 				n->init_peak = 0;
 				aggregate_requests(n);
-				p->set(n, n);
+				icc_provider_set(p, n, n);
 			}
 		}
 	}
 	mutex_unlock(&icc_bw_lock);
+	if (commit) {
+		list_for_each_entry(p, &icc_providers, provider_list)
+			icc_provider_commit(p);
+		mutex_unlock(&icc_commit_lock);
+	}
 	mutex_unlock(&icc_lock);
 }
 EXPORT_SYMBOL_GPL(icc_sync_state);
diff --git a/include/linux/interconnect-provider.h b/include/linux/interconnect-provider.h
index 8a2f652a05ff..c8034cfc1abb 100644
--- a/include/linux/interconnect-provider.h
+++ b/include/linux/interconnect-provider.h
@@ -46,6 +46,12 @@ struct icc_node *of_icc_xlate_onecell(const struct of_phandle_args *spec,
  * @provider_list: list of the registered interconnect providers
  * @nodes: internal list of the interconnect provider nodes
  * @set: pointer to device specific set operation function
+ * @commit: pointer to device specific function that applies the state recorded by @set, called
+ *	    after @set without the bandwidth lock (optional). It can be called before all nodes of
+ *	    the provider are added. icc_node_add() and icc_sync_state() call it with the
+ *	    interconnect lock held. It must not take device_lock(), must not vote on paths with a
+ *	    provider that has @commit, and must not be used on paths that are used from memory
+ *	    reclaim
  * @aggregate: pointer to device specific aggregate operation function
  * @pre_aggregate: pointer to device specific function that is called
  *		   before the aggregation begins (optional)
@@ -55,12 +61,14 @@ struct icc_node *of_icc_xlate_onecell(const struct of_phandle_args *spec,
  * @dev: the device this interconnect provider belongs to
  * @users: count of active users
  * @inter_set: whether inter-provider pairs will be configured with @set
+ * @commit_pending: internal flag, the provider has state that @commit has not applied yet
  * @data: pointer to private data
  */
 struct icc_provider {
 	struct list_head	provider_list;
 	struct list_head	nodes;
 	int (*set)(struct icc_node *src, struct icc_node *dst);
+	int (*commit)(struct icc_provider *provider);
 	int (*aggregate)(struct icc_node *node, u32 tag, u32 avg_bw,
 			 u32 peak_bw, u32 *agg_avg, u32 *agg_peak);
 	void (*pre_aggregate)(struct icc_node *node);
@@ -71,6 +79,7 @@ struct icc_provider {
 	struct device		*dev;
 	int			users;
 	bool			inter_set;
+	bool			commit_pending;
 	void			*data;
 };
 
-- 
2.34.1

