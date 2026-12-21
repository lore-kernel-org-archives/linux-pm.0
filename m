Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797866130;
	b=cZEMErakwpyagKCZgBIRa9FK0VDKY4+ENlWGADAU9E6rBba10/AjlTOqhag1ufKPPvoB
	 lEWDtd9Y9xA/bgVk99a5jH8Jkmsu5waJF1P5LFeT4ImC9BbcBIjq9ZtKDcu1hUmoe78fL
	 7Oby9+FxZo0iy39GfSRmjEjLLEOiYOi3WWQlv3I5GJmQ1w1oHXrf/wGkpoRopKiHfMIMd
	 EUQJRI5zrAzfEW8Zp93OtDo9PUg4oDzuHvVcHWbWTtiHREiE6YCNq5Th7QsEQIz7ccfIj
	 /Y9kYvINcDSJhYKNc3HtLYEYvtOU7XoEnkidSVb9W477LhXv04UlP1xyGkoBh+iVn4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866130;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m0bISreNfdL2nho//IZbol7w2MRdo0jcSg/bd77AC5s=;
	b=cMnqX/g9XgtCxIYXHlGsLZxk7R8znoT2DGEPOhwbrjLS+vHFtaoTpoQ+IeH2qlnftPzV
	 zInKwj3owi0egA/kDaeQp2xwLi8dF60SLkqoG9oVoXpBno23m/EWhNA5fZlO1zJ98hCSD
	 U+2vP5ZgwQALuC1O6N/x8QmfZoSvYCqzLq8R+z/4ug+eewOU77U68jiIvCgDp8F6npSgt
	 RJ4iVyCk/TOeVo+fsj1TaHyzXsErSc4rSg9VcE0s5b4kUzvHoETGLtpsrefOx4eecg9qs
	 tWmkzQDw2MB89IDzqHpLmA4sxJD5ohB2vvCp8Q514LEFpuG5Kk1vsPuLCuCCfTF+Fyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azedSjfS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA28606A31A;
	Mon, 21 Dec 2026 15:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azedSjfS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797866129;
	b=hg7twtLG7CH+ltzOhGpCgwzZEQu+VO7sznayJrXFF8OQhW7/ETxzLQJYXqYrFgf7L4Xv
	 Xu1mPKV5ZxGU/AfG5wg24A0peFCX7PsEgGkytkyQRBNMFZJ6Kejer1/7YIpOPD15Z7e/o
	 wIqLo5wB77W3kBXQdlmw1c0Vm3gMYLDDNC8SJRqZg8campF59kgZeblfStyuPw7X+1vrF
	 +smbIeByiSSDf6Ty2Rwxk9BP2HSO9M612x58u7n4a9H8eFU34rl9X1UOm2Nlu3BvcPAL3
	 IELqpV5bimKCBPcqwe09PbfRio6O6nB3w7XKu6GqOzcliDbWwbOhBg26Qdq8hs08uAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797866129;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m0bISreNfdL2nho//IZbol7w2MRdo0jcSg/bd77AC5s=;
	b=KxAoEWkgKCMeRJXuKCyq4pkNsaRZqb8ZjqhqHaEHK7HLqMu45hVj53KO9fIPDwcd0PG2
	 h8OlB10XNaYcLBSc4KlBdx9s57l9eWVoBp7GLZh0txB86OHWPJoOQxRptx1ugTFyTg3rm
	 FdL3bpiacqmSIwOk0EEpwtc/6nJ8qwB8NkCk7Ef8uHMNQlCyn0C4obtUOPlPbBGUrOMJY
	 E1yWtud4tvQCGu+LKRnDgjj59ovvHAKQ2a4Ynsme3u85e9nQthgUzV5HqmzIJoWyJdotz
	 b0EqelZOjg27S7e58qA4Jbgoq6QJNyRMWEwISI1m2dSCbOuwSAvXnRihR3hvnesEAYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 64BDE1F000D9;
	Mon, 21 Dec 2026 15:15:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797866129;
	bh=m0bISreNfdL2nho//IZbol7w2MRdo0jcSg/bd77AC5s=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=azedSjfS6rxV72AVrk5m7fkF4/G4Yx5gqMNmZBBp6El3qSa650/FOMmpD1AK8avmN
	 XhSS88iAAuUCni8lB6LjOHnf8CchQbnEUunMFSWGs0ZncjONmVSCyWBIkLDaFmZELP
	 CMUFX43+SQjlLQyHyvkRNHZhlL3OcpFAtRF8xhivN0EZ8a28ewF4kipgOge7V5G0FB
	 PPjwR76vOwYhze/C/FClXU2Quy54g/Vfj+EKIhRVV3Y3Bhy9V4T3H4Ld6Z/xNVe3Ff
	 vMY+pJHd94aNM9sco+wkqrQ5zCwP2HxhZ7XQgDZVomiUGV2UJP8DY4aAiQ3ll/JfB2
	 ZMGeJxWYofRYw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9EC7A5630C;
	Mon, 21 Dec 2026 15:15:28 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Date: Mon, 21 Dec 2026 16:15:29 +0100
Subject: [PATCH] interconnect: qcom: msm8974: Add the missing route from
 PNoC to DDR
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
Message-Id: <20261221-msm8974-icc-pnoc-ddr-v1-1-d5e66e8d5c1c@atlr-engineering.com>
X-B4-Tracking: v=1; b=H4sIAJBCKWsC/yWNwQ6CMBBEf4Xs2U3cItL6K8RDu12lJhTSoiEh/
 LsUjm8y82aFLClIhke1QpJfyGGMO9ClAu5tfAsGvzOoq7qTUoRDHrRpbxiYcYojo/cJiWxt20Y
 bUzewT6ckr7Ac2u55cv66j/BcXKXhbBZ0yUbuS3RglGXG84g0bNsfpSStmZ0AAAA=
X-Change-ID: 20261221-msm8974-icc-pnoc-ddr-11a3a7589935
To: Georgi Djakov <djakov@kernel.org>
Cc: Brian Masney <bmasney@redhat.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 Alexandre Rapaille <arapaille@atlr-engineering.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797866128; l=1408;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=bWuhrvaz6Z4VqjCya4lr+nVCtn5yQpqL/zMSk7xriJg=;
 b=tGjp1MGso0ejNyVKL07DQvZur/fsbbhUeW5ovi3vHWBTrhWDnbZVNpAh7PkAqREDYYXleWQBY
 iOIoR0/2SseDGuJxmuVeO/aCshESVrIerEUtJkya9yzJHjHXqsIvc8U
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <arapaille@atlr-engineering.com>

snoc_to_pnoc only links back to pnoc_to_snoc, so no PNoC master (SDCC,
USB, BLSP) has a path to DDR and icc_get() returns -EPROBE_DEFER forever.

Link it to snoc_to_bimc, like the PNoC gateway on qcs404. On a
Fairphone 2 the SDCC1 to EBI path now resolves and accepts votes.

Fixes: 4e60a9568dc6 ("interconnect: qcom: add msm8974 driver")
Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
---
Tested on next-20261218 plus the pending smem fix [1], with the
interconnect debugfs client. No device tree uses this route yet.

[1] https://lore.kernel.org/r/20261218-smem-msgram-device-v1-1-7866eb6a692d@atlr-engineering.com
---
 drivers/interconnect/qcom/msm8974.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/interconnect/qcom/msm8974.c b/drivers/interconnect/qcom/msm8974.c
index c020c61126ca..bf8d94daae0a 100644
--- a/drivers/interconnect/qcom/msm8974.c
+++ b/drivers/interconnect/qcom/msm8974.c
@@ -1359,7 +1359,8 @@ static struct qcom_icc_node snoc_to_cnoc = {
 };
 
 static const u16 snoc_to_pnoc_links[] = {
-	MSM8974_PNOC_TO_SNOC
+	MSM8974_PNOC_TO_SNOC,
+	MSM8974_SNOC_TO_BIMC
 };
 
 static struct qcom_icc_node snoc_to_pnoc = {

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261221-msm8974-icc-pnoc-ddr-11a3a7589935

Best regards,
--  
Alexandre Rapaille <arapaille@atlr-engineering.com>


