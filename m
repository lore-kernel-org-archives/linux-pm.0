Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798541691;
	b=b/oYanm2aqPkUIU6bf3ouZU+9wawRpkZRI8/IVpkgjjlpqiyupVfGg2BjJhNRhgasiNo
	 785ePCPq4wXv9WAN+YoS/pkvM9AF0KlFn1FyI/xhMo2bbwYiiH/isqkKknVxtSCZFG1xS
	 R1r7xfijCWPCUcMMoNwlxccDh6Wk2F7wRtajaiOyqgbmnhee0Le6HJk6u8jwUzsZH2VaW
	 8BTFlDoxM574C6S07vXGew/sN6EuuFR8o2J1CQm1J8LaSr4JCj2lr+dFpUNw50EBJej1L
	 CDFBzR3n8VwjTipJ0B3Kf3VvGEkkarUlOVydOHnqP9rGJVItLyRGtR+2Vko8CMtMKJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541691;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CnCVq+OwTGqeGNTqQCgIcGoUCNTTjaNcUEr55NqzF3Y=;
	b=4A7NjkIpCGrw8nQ47URIbDsO2/gMItHbUzStJk2TB9i51CZ8jmtqiiOclGZu51tnUrNM
	 qUx7D4Z+UBsBt0afaMfuHV2teJRREK2OYuYybnQyWmnpXXfliIVnjABaTyPVDvndouhwh
	 yJNZn8oc0pQC8CgmVbf5vFg7+6DJ7a/cnMAw5YZMwLoxUw/YL/i9MpRoMviD+BsHWqwnI
	 xow3FaI78fUl7E2VMjCAdPwY9kMdo57y8SZh6BpGZExlFbY+4SMEwWeS6lkkfKMMlB58M
	 9j19mMs9uTHIqDLtf8vugMIaMCrPb/to4uOCtuytHpXI1zo07zs4sUyiv9XNI2ZX1qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QsklCQ2g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52D1606A31F;
	Tue, 29 Dec 2026 10:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QsklCQ2g
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798541691;
	b=jInSEkTXDEVFL8Pry5D5TEOrucnrWiOEQRfMk24GLe/eSfEV74fvOE8FdlmYJmutJwGX
	 OnK/lj5j+lfk+VR7IaAznXpE7oYHeSzlQliS7Idb1ZnjP4nRYjIa4BYb4cNEJf0goqi/1
	 QMWZT5yim4VoMSDNjWuWIYv1PDd4/jBu4Vl0EMYzl9RBR0ZQnSMUczZJ5jOGjK7UvCGAA
	 ZbAUbDMt42wSggDY8xhP2x4dCwAp3TI0H3F79YEjFGsVR9jv5e66GIq3zGdYgw/T2P5N+
	 x2U9ksU5oQ0WvIkbEy8k3WC+D1nZ09pDmdeCa7jvjrq4+RuowGwba7xRwCe7AwyFrOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798541691;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CnCVq+OwTGqeGNTqQCgIcGoUCNTTjaNcUEr55NqzF3Y=;
	b=DdU2sYdERUFHBJ5gDqn3KUuc6A+3cwxbszp/4mx1WWvbKPfK1HtKRMZp8jaBoIcDLuab
	 BN0xqrxKQUDCQWIu9bnZ1oj/XJS3uXkaKqa80PRlAiRqB7hgRkSeDZZ/IvyBIC/0ZfnBj
	 BxOlbBpuFllid79XYa2+5iTX6MqHnd2AORtNNAPawJdT1xEub0AR1RA1oy/McQVdSN/Re
	 zw1uINVpCw41zTCTSVPlCJSINE1CzeNdaxkPWpXUrLhJ8gF4o2WmsCxX8NDCTy2/tPwbW
	 uJhnw1/23yJGh4EdAG0rFP9ukKLEnUcKHK0faQMLx8O7nCU5gsTFsCzYigpcJ9gwHsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BBBE41F000DC;
	Tue, 29 Dec 2026 10:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798541691;
	bh=CnCVq+OwTGqeGNTqQCgIcGoUCNTTjaNcUEr55NqzF3Y=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QsklCQ2g3JdeC/KFla+jS6zFTkRaRPYqG9sLe2tfmD9eNkBcRVo6N4hv7xGGy0kGm
	 MUm7EgekdncK6+yacVDNtUK8n7lDJbnKYOzqrmVv2UsaZfvCP4lkXrHtycBg4m7mrA
	 kHWzhAMwpPZ0hQdiCCgJeKzE1i3duUGgm7YQ74bv2AAmqwFTi1JmROZBRjLAlyexYB
	 UeM9HdXlsmZwdgWu0SG1nsDRZR2MmbTVPiIaGazlEQL4Unv8kaooWNTWYPut4EpRFW
	 JXvop1d1PsMdEiGa8O8fwbA+8mPMpzYDmzLwtJyffUWtIaeK54Ch6F1egjQAEPFkWX
	 MrbVoQ9dgNQHA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 174F658604;
	Tue, 29 Dec 2026 10:54:50 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Date: Tue, 29 Dec 2026 11:54:53 +0100
Subject: [PATCH] interconnect: qcom: msm8974: Don't send RPM votes that are
 refused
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
Message-Id: <20261229-msm8974-icc-ap-owned-v1-1-d28ed9935973@atlr-engineering.com>
X-B4-Tracking: v=1; b=H4sIAHyRM2sC/y2N2w6CMBBEf4Xss5vQqlz8FeNDu11lTSiki0pC+
 Hcp+ngmM2cWUE7CCpdigcRvURniBuZQAHUuPhglbAy2tJWxtsFe+6atTyhE6EYcPpED+rKuzJn
 aEI4OtumY+C7zrr3efqwv/2Sasis3vFNGn1ykLkc7Rp4n/B8ZWNcvtoWK650AAAA=
X-Change-ID: 20261228-msm8974-icc-ap-owned-b07615c9dd3a
To: Georgi Djakov <djakov@kernel.org>
Cc: Brian Masney <bmasney@redhat.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 Alexandre Rapaille <arapaille@atlr-engineering.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798541692; l=5840;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=auTSQu2r0yVhPB8vr3t2IESnrxatd87feG1uh0wdIRg=;
 b=z2mQkj+m7aNDDHkpRF+GLckiBk6Nfs5JLZUpM0pO8RYzJdo0T60OEmpSOXTxSz9ihvaX/bgD7
 W1Qo+tzdXKqCGM7a1mXyM8IRMYcLsyQshAMdU7TCpMZPKLvqiNqI019
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <arapaille@atlr-engineering.com>

The RPM of the Fairphone 2 refuses the bandwidth votes of some nodes.
Each one logs an error, 20 lines with the GPU enabled:

  qcom_icc_rpm_smd_send mas 6 error -6

Most of them are programmed by the CPU downstream. Mark them as AP owned,
so no vote is sent. The others are on the OCMEM path, drop their refused
IDs.

QoS is still not programmed.

Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
---
Tested on two Fairphone 2 with next-20261218 and the GPU enabled locally,
voting on every node that has a route. The errors are gone, the other
votes and the bus clocks are the same, and the GPU still works.

Nodes without a route are not tested, so I kept ignore_enxio. Other
msm8974 phones are not tested either.

The kernel also had [1], [2], [3], Dmitry's IOMMU series [4] and some
debug code.

Assisted by Claude to find the bug and write the fix.

[1] https://lore.kernel.org/r/20261218-smem-msgram-device-v1-1-7866eb6a692d@atlr-engineering.com
[2] https://lore.kernel.org/r/20261221-mmssnoc-s0-axi-v1-1-60d7b7c6b508@atlr-engineering.com
[3] https://lore.kernel.org/r/20261221-msm8974-icc-pnoc-ddr-v1-1-d5e66e8d5c1c@atlr-engineering.com
[4] https://lore.kernel.org/r/20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com
---
 drivers/interconnect/qcom/msm8974.c | 32 ++++++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/interconnect/qcom/msm8974.c b/drivers/interconnect/qcom/msm8974.c
index c020c61126ca..6d576e58d93c 100644
--- a/drivers/interconnect/qcom/msm8974.c
+++ b/drivers/interconnect/qcom/msm8974.c
@@ -187,6 +187,8 @@ static struct qcom_icc_node mas_ampss_m0 = {
 	.buswidth = 8,
 	.mas_rpm_id = 0,
 	.slv_rpm_id = -1,
+	.qos.ap_owned = true,
+	.qos.qos_mode = NOC_QOS_MODE_INVALID,
 };
 
 static struct qcom_icc_node mas_ampss_m1 = {
@@ -195,6 +197,8 @@ static struct qcom_icc_node mas_ampss_m1 = {
 	.buswidth = 8,
 	.mas_rpm_id = 0,
 	.slv_rpm_id = -1,
+	.qos.ap_owned = true,
+	.qos.qos_mode = NOC_QOS_MODE_INVALID,
 };
 
 static struct qcom_icc_node mas_mss_proc = {
@@ -215,6 +219,8 @@ static struct qcom_icc_node bimc_to_mnoc = {
 	.buswidth = 8,
 	.mas_rpm_id = 2,
 	.slv_rpm_id = -1,
+	.qos.ap_owned = true,
+	.qos.qos_mode = NOC_QOS_MODE_INVALID,
 	.num_links = ARRAY_SIZE(bimc_to_mnoc_links),
 	.links = bimc_to_mnoc_links,
 };
@@ -623,6 +629,8 @@ static struct qcom_icc_node mas_graphics_3d = {
 	.buswidth = 16,
 	.mas_rpm_id = 6,
 	.slv_rpm_id = -1,
+	.qos.ap_owned = true,
+	.qos.qos_mode = NOC_QOS_MODE_INVALID,
 	.num_links = ARRAY_SIZE(mas_graphics_3d_links),
 	.links = mas_graphics_3d_links,
 };
@@ -637,6 +645,8 @@ static struct qcom_icc_node mas_jpeg = {
 	.buswidth = 16,
 	.mas_rpm_id = 7,
 	.slv_rpm_id = -1,
+	.qos.ap_owned = true,
+	.qos.qos_mode = NOC_QOS_MODE_INVALID,
 	.num_links = ARRAY_SIZE(mas_jpeg_links),
 	.links = mas_jpeg_links,
 };
@@ -651,6 +661,8 @@ static struct qcom_icc_node mas_mdp_port0 = {
 	.buswidth = 16,
 	.mas_rpm_id = 8,
 	.slv_rpm_id = -1,
+	.qos.ap_owned = true,
+	.qos.qos_mode = NOC_QOS_MODE_INVALID,
 	.num_links = ARRAY_SIZE(mas_mdp_port0_links),
 	.links = mas_mdp_port0_links,
 };
@@ -681,6 +693,8 @@ static struct qcom_icc_node mas_vfe = {
 	.buswidth = 16,
 	.mas_rpm_id = 11,
 	.slv_rpm_id = -1,
+	.qos.ap_owned = true,
+	.qos.qos_mode = NOC_QOS_MODE_INVALID,
 	.num_links = ARRAY_SIZE(mas_vfe_links),
 	.links = mas_vfe_links,
 };
@@ -703,6 +717,8 @@ static struct qcom_icc_node mnoc_to_bimc = {
 	.buswidth = 16,
 	.mas_rpm_id = -1,
 	.slv_rpm_id = 16,
+	.qos.ap_owned = true,
+	.qos.qos_mode = NOC_QOS_MODE_INVALID,
 	.num_links = ARRAY_SIZE(mnoc_to_bimc_links),
 	.links = mnoc_to_bimc_links,
 };
@@ -860,7 +876,7 @@ static struct qcom_icc_node ocmem_noc_to_ocmem_vnoc = {
 	.id = MSM8974_OCMEM_NOC_TO_OCMEM_VNOC,
 	.buswidth = 16,
 	.mas_rpm_id = 54,
-	.slv_rpm_id = 78,
+	.slv_rpm_id = -1,
 	.num_links = ARRAY_SIZE(ocmem_noc_to_ocmem_vnoc_links),
 	.links = ocmem_noc_to_ocmem_vnoc_links,
 };
@@ -938,8 +954,8 @@ static struct qcom_icc_node ocmem_vnoc_to_onoc = {
 	.name = "ocmem_vnoc_to_onoc",
 	.id = MSM8974_OCMEM_VNOC_TO_OCMEM_NOC,
 	.buswidth = 16,
-	.mas_rpm_id = 56,
-	.slv_rpm_id = 79,
+	.mas_rpm_id = -1,
+	.slv_rpm_id = -1,
 	.num_links = ARRAY_SIZE(ocmem_vnoc_to_onoc_links),
 	.links = ocmem_vnoc_to_onoc_links,
 };
@@ -960,7 +976,7 @@ static struct qcom_icc_node mas_v_ocmem_gfx3d = {
 	.name = "mas_v_ocmem_gfx3d",
 	.id = MSM8974_OCMEM_VNOC_MAS_GFX3D,
 	.buswidth = 8,
-	.mas_rpm_id = 55,
+	.mas_rpm_id = -1,
 	.slv_rpm_id = -1,
 	.num_links = ARRAY_SIZE(mas_v_ocmem_gfx3d_links),
 	.links = mas_v_ocmem_gfx3d_links,
@@ -1380,8 +1396,8 @@ static struct qcom_icc_node snoc_to_ocmem_vnoc = {
 	.name = "snoc_to_ocmem_vnoc",
 	.id = MSM8974_SNOC_TO_OCMEM_VNOC,
 	.buswidth = 8,
-	.mas_rpm_id = 53,
-	.slv_rpm_id = 77,
+	.mas_rpm_id = -1,
+	.slv_rpm_id = -1,
 	.num_links = ARRAY_SIZE(snoc_to_ocmem_vnoc_links),
 	.links = snoc_to_ocmem_vnoc_links,
 };
@@ -1396,6 +1412,8 @@ static struct qcom_icc_node mas_crypto_core0 = {
 	.buswidth = 8,
 	.mas_rpm_id = 23,
 	.slv_rpm_id = -1,
+	.qos.ap_owned = true,
+	.qos.qos_mode = NOC_QOS_MODE_INVALID,
 	.num_links = ARRAY_SIZE(mas_crypto_core0_links),
 	.links = mas_crypto_core0_links,
 };
@@ -1472,6 +1490,8 @@ static struct qcom_icc_node mas_usb3 = {
 	.buswidth = 8,
 	.mas_rpm_id = 32,
 	.slv_rpm_id = -1,
+	.qos.ap_owned = true,
+	.qos.qos_mode = NOC_QOS_MODE_INVALID,
 	.num_links = ARRAY_SIZE(mas_usb3_links),
 	.links = mas_usb3_links,
 };

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261228-msm8974-icc-ap-owned-b07615c9dd3a

Best regards,
--  
Alexandre Rapaille <arapaille@atlr-engineering.com>


