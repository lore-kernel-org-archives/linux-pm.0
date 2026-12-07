Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660255;
	b=DYCWrUGuNbgYdrkNJFveMnaLtfixu+YhETwTpPatWLB009SoFAaxsXLO95tqLHm6zTd+
	 PdqZ3f34OldAOKA5abrEZjJnhbCFus+zVSvUcfHcdiZFiy2HOxBtPoJvX1EZVqaP9G3FZ
	 uc3q84eOAixOfaofCCeAm1JWyu3RrEEMc1B6DkjY+5hkMW+wpn/RsRBV6Al6UanoueQEw
	 Tgg/IEh4scQ0vh+LwAlKbMvhWPmnprr+RUQ/E5wX5Agh1v3aldr0CwFVdba3hFOq1HQes
	 Cat57Etho0gtEK6U6aKtMugGvEo7DroL68fjPZDfPoL3mszNLEe49BEsZA2EbhksyXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660255;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=665bJR9PzomvXhAjnF0sZCBjVH78KEs3r7Vt+IBJAMs=;
	b=NqeEwtP00BktfUtjdOkgE0AX7zB9rHies8Ke3c846yddYYiPtiHE77Iv6acUXkK/1Zam
	 1h/biJdVsuvppAfI4CD9bH+h859paZBq35tm87o+EnFLwBvZ79Fxzfv7AW+sZ2AJawndT
	 qXoUwc+3d2sxeZSxbCzVGOj+aRQIjZ9ANI1S9+p0fthZW19PtwBPIu2Aey6I2kcktx4s/
	 1bVM13Srkj62kIFlWO8BAzZJOwJsnybu3yoiPYazNeyMe9Qcqw2fNVqGbDR4y+TK1hUag
	 k+qB1AROd8Gfj8C1A/1vt61BZXtG2xUPATt3pkZAYe80WOdlGEsgFn9HeOOzAzbbO7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f21Zjugm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J7Ql+DWd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67DD5606A698
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 16:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67DD5606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f21Zjugm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J7Ql+DWd
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FVIHi3507358
	for <linux-pm@vger.kernel.org>; Mon, 7 Dec 2026 16:17:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	665bJR9PzomvXhAjnF0sZCBjVH78KEs3r7Vt+IBJAMs=; b=f21Zjugm8IpFOYvP
	rMxOp2e3z6esPk/kPPesmKD5f1XGUzESz+sQ1D6+OY12TPcaOxaYE6YJo60UBlSA
	0NeCyTALlsSxdS787fURpQu7Tmpf3i4/34ltxAHQ+xNvVASCgU7JLOkrGgUIeID3
	9m4AY3yRGvZ6ZGirhWLKJLhkM4JNAgEbEwuAKfix76FRd/Dvepo0YkFTa163n2aA
	Vst1jtcEbwvjJyTwD2vbFtUYIvZ8l4ZDRiucJZTC309820h5BPegQfTPq+GfD8XR
	haI3jw+Jb/lanVTbRsuXXAJxqus7kmI7IV0f6BPvO577rX5EkeFCqUzSqncBo9Fx
	NQMHaw==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf417xc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 16:17:33 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67dcb5f084cso6094764d50.1
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 08:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796660253; x=1797265053; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=665bJR9PzomvXhAjnF0sZCBjVH78KEs3r7Vt+IBJAMs=;
        b=J7Ql+DWdEysxf740ZcP++L48QcKC1wWv2MgG0lbfVDnh7ABzOTHzlAblqd4s0ZUKqA
         9ybOaTaNdBxt2YGoAI2fBiPANknA2bh4LO855r8fATwnK7etC5QmIG/U70TwLTw5iA/x
         unZZEypW4W9WreropfSEmsbAtJoUhmfR87ON9WCAX0RsaXr0Mc0KgrmXtIzIGdNi48uu
         ppAJ5RokkHUw5/Cdqx0dB+B2OU+UvQBDt2p1mlFUFn2+dvCeCbPMCRm+C6h1IOuGV6AC
         bRPm5Zy9TXHa6ibR5ixrSt4MWnHBS++2wPmMjJT1HDO2QIqXOQdvMp/tZqmUfRA1kjHs
         34QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660253; x=1797265053;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=665bJR9PzomvXhAjnF0sZCBjVH78KEs3r7Vt+IBJAMs=;
        b=Fy+r93fDqfHZ0qY48SAvIdtBCjrZ67RSfzgWWk01HQqSL0E+y1Ac6CwWi2lcTl/Mjr
         WLVAISjX+L+ZwgT7/M/WEBTly4g6ZvYjgCDMYuQFPx5MhvKZTOznR6e8KDNTV6pIzoKD
         fz7jqUbif/thwJaJeeivzU/VE9bEAnPfvpbsbsUbd84ZDGtWi6lYEBlD1LDg8vlHNfvE
         akE/K40QWjPRxwWi6rJcPm4qBkVSORBkK+NHWA0CJZG3hKT9lDVFw1E7s5xv4ofRpB1H
         v7ESF3cx6Ra/BGxIZ6m+kgMttfr8JsLdKm3eBqtYyQokMOMkNTXZtYwiCK076wU78S9L
         jadQ==
X-Forwarded-Encrypted: i=1; AL+hErFK5m5X3Gh5CT1loskBfH/AiYDL3eMvMrFRLSWk0OZM5rvMr8s9U4+xLkGGm7Oow/19shrGPm7Cbg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHVAPpcZ3jYZjj8iY2K5CJ+hztNaWBNxzkkeT/izUqYXAsRD9IK
	1BciZHNYU19pkpaA7hfqqksR14F+xz3ut+5QKdqtsdNMjUaXsS2pXjeSjOtH4yE+TSuM1owUYFC
	DAzsJerAeie6SchoVdGMqZ5clyXMZB9f9+xNj+RttNj0+c9dPTR/6u/g2ax2MdPeocVIS+g==
X-Gm-Gg: AZFdTZcKUZW6ysZxrGtl/RaEqtobpeL/23cwLwX5qhmpp30i0x4F70mWoa5lAHKAa+y
	+ByToteZb6NVNgT1GkzXnijPNPPfIPBRn6L6c17srOGd5gzRyHuXEZOhCjX0cxjZx7namJHac0s
	NgGYG80u6eFIMpHOxTGcjMe609BFX5deQBBsEMAuopjKPKECGn1u2gh07HdYXHnuHp+8yf2eQxs
	nL3qXGapG1/uKyCQ5ecglMYmEOmuV3OMYabol/PpDXweWXbfJS0/ffRC32ra4tD6Oa3l3QleFM+
	9iA3+BLB4mVojTvR5sKSKeUS2Y/UUp9oQd7g6CypJq9l/USSPevKY+s0G2fQl5zFHWIcknmVxrO
	xDLPkQQ/54Mpj3BV3+TKesV49hXTIGGPQJteGiLKw4LiXcDJV//sCuQU=
X-Received: by 2002:a05:690e:1185:b0:67d:c37d:331c with SMTP id 956f58d0204a3-67f7249b3f0mr4478389d50.159.1796660252454;
        Mon, 07 Dec 2026 08:17:32 -0800 (PST)
X-Received: by 2002:a05:690e:1185:b0:67d:c37d:331c with SMTP id 956f58d0204a3-67f7249b3f0mr4478363d50.159.1796660251762;
        Mon, 07 Dec 2026 08:17:31 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm319068605e9.8.2026.12.07.08.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:17:31 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 18:17:15 +0200
Subject: [PATCH RFC 2/2] remoteproc: qcom: pas: Unbind the remote
 processors across hibernation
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-2-86f0c1345aeb@oss.qualcomm.com>
References: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-0-86f0c1345aeb@oss.qualcomm.com>
In-Reply-To: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-0-86f0c1345aeb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, Birk Skyum <birk.skyum@pm.me>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=11920;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=0q87SeMKNFFOL+4NvUxYaMpqBPReS0uiF4x0/bt8cDs=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrFtwVhyIcDoLWYcHO0sNoCZkROJyl8yUE02BKc
 jAvbmdtr3eJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxbcFQAKCRAbX0TJAJUV
 VhJpEADB5Tgrd8OYF2lLy2XCQ55JVgB39obFsLQUK25bPRBR7wWevWm+VoKN7WwzhHg/j+wTCoU
 j2H6ITJk6Oqs8cccD+Kq5Aebnegs1z09x70M1tWJNV9Ual0bnUi3lCCApPCDW4CyBvs6L8ytOmR
 8ZUnpF7Oi3CA/rCmQ3WdaFUCwSLU5K3jI5ovA6Os22uLQ/FLsNzgKy5fTeLZgilbqNEhd/RMmOG
 /Ojd5f2k9En3X3Q/M8Vx7nK/y+du+uJNjgyCkvohi1F/0NQO9R579RXACT2jZd30zNJFxBk9V5+
 hSekmsW6M7AxdsoIWhHqOckfJStT0rsa1mofbuwU65CMz/sBX4mdgO8DyYzoeKKZepZKWuz+Kkl
 QINd5thY2ROnJ2J4+URxIp/hfHF770KS6y9/9D+EchI1076r/v7VWgtMX1xRXA1nf1kV60fu3wO
 3TwSGAjqf9wdUqEaOxDzJOpIkbRdorEiPcdvIOactZNtTDLg3ofi/1FUcEjRkgkaWCi0TWTWd6n
 iGi3e3IhficH2b6soPO6Q8b2zlv4d5YTxLJwbJk3k7LBAxPv2RbQXdJIEc2UqTfDeULYHvMhCC3
 psvpJwx4NpMWLQKxP2YmGE+PHftTr1k284/XVT4Znc4ZfQW45oXQBZnf8s43wovCY7gcTmTRPne
 k+CHmW5YbGmHc/w==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-ORIG-GUID: i560SUGBPBVRuaRNJqhCwBPbA_r0SZDk
X-Proofpoint-GUID: i560SUGBPBVRuaRNJqhCwBPbA_r0SZDk
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16dc1d cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=5Ucdq84sWb-xOUiTCboA:9 a=QEXdDO2ut3YA:10
 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfX01JTaAAQzUZ4
 4DPDEEL8eiiXdh+sL7wAlxRfQJpL9gD4oi/rtGt43SnVEJ7amb3iVluQewOQRUSaaP9YvT497gL
 ruTkj7OURlYeXZqYqFbHDXI8/2C4SF8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfX3DEfRjZq7aQK
 26I6HryBlahaGfnU0kQ2VixQ/q6XPK5EY4soBPZS/FZrcm7aHfLnl2qdCU5IRbk4h9Az9cEaKcj
 dV1L9Ar+pJusVy1vcUgVUvmiquiRYaoyoOanBbC3Q9/pJSykZTM3sTYa5dVMFUv7h3X6ZPzl3qI
 FFjA9dKZzl6bYuZ66aJb0yfGzfuLklXmA4XRUjSSuwUI+Velpxal5GIfJ1UlRNXrKExvrMGcrjg
 Cdv3ctZIpxZQq6G/2F7LGSAtOlH6OfIuls23uhfa5TMfQ22T2i6Y/2yRCnZUIT5o4dyW4d18zeS
 t/aPPOoKHQqpdww3SttcRi2eJsUJt4jv89GbvteOwdVJ4qG6umBrFKsJ+W7hKpjoRBU5Wn4U4HI
 UJPafmcplLOeBicD+L7CoOxP86wLyQqIG1nDf0Wm+kc/Wi2w6i6QY812wSfYObV2+NP60/fxZ2q
 b92cSFn0s5icu0mq+XQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070054

A hibernation image is restored after a power cycle, by a kernel that
may have started or attached to the remote processors itself. Neither
the processors nor the shared memory, smp2p and GLINK state they use
match what the image remembers, so the restored kernel cannot talk to
them, and cannot stop them either:

  qcom_q6v5_pas d00000.remoteproc: fatal error received: xport_smem.c:709:Assertion 0 failed

Make sure a hibernation image holds no session with a remote processor.
Before the image is created, and before the kernel that loads an image
jumps into it, unbind the remote processors. The ones we attached to
are detached from by the remove callback rather than stopped, once the
devices depending on them are unbound, so that they keep running. Once
the restored kernel runs again, or if the hibernation or restore fails,
bind them again.

If a remote processor cannot be detached from, or the devices to bind
again cannot be remembered, give up on the hibernation. A remote
processor that probes while the others are unbound is not bound, it is
probed again once the hibernation is over.

Unbinding rather than just stopping them matters for the devices that
depend on what a remote processor provides. fw_devlink makes the
remote processor the supplier of the consumers of nodes below it, like
the LPASS macros using the clocks of the ADSP, as those nodes only get
devices once the remote processor runs. Stopping the ADSP alone takes
those clocks away from under the macros and resets the machine, while
unbinding it unbinds the macros first and probes them again once it is
bound again.

The kernel that loads the image must not have attached to a remote
processor that it cannot restart, as that processor will not accept a
new GLINK session afterwards. For the same reason, a hibernation that
is given up on after the remote processors were unbound leaves such a
processor unusable until the next boot.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 270 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 268 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index b29ba49bc93e..f9c1587f7cef 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -22,6 +22,7 @@
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
+#include <linux/suspend.h>
 #include <linux/firmware/qcom/qcom_pas.h>
 #include <linux/firmware/qcom/qcom_scm.h>
 #include <linux/regulator/consumer.h>
@@ -146,6 +147,8 @@ struct qcom_pas {
 	struct qcom_pas_context *dtb_pas_ctx;
 
 	struct qmi_tmd_client *tmd_inst;
+
+	struct list_head node;
 };
 
 static void qcom_pas_segment_dump(struct rproc *rproc,
@@ -922,6 +925,215 @@ static int qcom_pas_setup_tmd(struct qcom_pas *pas, const struct qcom_pas_data *
 	return 0;
 }
 
+static LIST_HEAD(qcom_pas_list);
+/* Protects the lists below, except the rebind one, and the hibernation state */
+static DEFINE_MUTEX(qcom_pas_list_lock);
+
+struct qcom_pas_unbound {
+	struct list_head node;
+	struct device *dev;
+};
+
+/* Remote processors to bind again once the hibernation is over */
+static LIST_HEAD(qcom_pas_unbound_list);
+
+/* Platform devices that had a driver before the remote processors were unbound */
+static LIST_HEAD(qcom_pas_rebind_list);
+
+/* Set while the remote processors are unbound for a hibernation */
+static bool qcom_pas_hibernating;
+
+/* What went wrong while unbinding the remote processors, if anything */
+static int qcom_pas_hibernation_err;
+
+static int qcom_pas_unbound_add(struct list_head *list, struct device *dev)
+{
+	struct qcom_pas_unbound *unbound;
+
+	unbound = kzalloc_obj(*unbound);
+	if (!unbound)
+		return -ENOMEM;
+
+	unbound->dev = get_device(dev);
+	list_add_tail(&unbound->node, list);
+
+	return 0;
+}
+
+static int qcom_pas_note_bound(struct device *dev, void *data)
+{
+	if (!dev->driver)
+		return 0;
+
+	return qcom_pas_unbound_add(&qcom_pas_rebind_list, dev);
+}
+
+/*
+ * Make the remote processor known to the hibernation notifier. If the remote
+ * processors have been unbound for a hibernation already, it is too late for
+ * this one to be unbound with them, so have it probed again once the
+ * hibernation is over instead.
+ */
+static int qcom_pas_list_add(struct qcom_pas *pas)
+{
+	struct qcom_pas_unbound *unbound;
+	int ret;
+
+	guard(mutex)(&qcom_pas_list_lock);
+
+	if (!qcom_pas_hibernating) {
+		list_add_tail(&pas->node, &qcom_pas_list);
+		return 0;
+	}
+
+	list_for_each_entry(unbound, &qcom_pas_unbound_list, node) {
+		if (unbound->dev == pas->dev)
+			return -EPROBE_DEFER;
+	}
+
+	ret = qcom_pas_unbound_add(&qcom_pas_unbound_list, pas->dev);
+
+	return ret ?: -EPROBE_DEFER;
+}
+
+/*
+ * A hibernation image is restored after a power cycle, by a kernel that may
+ * have started or attached to the remote processors itself. Neither the
+ * processors nor the shared memory, smp2p and GLINK state they use match what
+ * the image remembers, so make sure the image holds no session with a remote
+ * processor.
+ *
+ * Before the image is created, and before the kernel that loads it jumps into
+ * it, unbind the remote processors. That stops the ones we started, after
+ * unbinding the devices that depend on what they provide, like the audio
+ * macros using the clocks of the ADSP. The ones we attached to are detached
+ * from instead, by the remove callback, so that they are not stopped. Once the
+ * restored kernel runs again, bind them again, which also probes their
+ * consumers again.
+ */
+static int qcom_pas_hibernation_unbind(void)
+{
+	struct qcom_pas_unbound *unbound, *tmp;
+	struct qcom_pas *pas;
+	LIST_HEAD(unbinding);
+	int ret;
+
+	/* Remember which platform devices have a driver now */
+	ret = bus_for_each_dev(&platform_bus_type, NULL, NULL, qcom_pas_note_bound);
+	if (ret)
+		return ret;
+
+	scoped_guard(mutex, &qcom_pas_list_lock) {
+		/* A remote processor probed from here on is not to be bound */
+		qcom_pas_hibernating = true;
+		qcom_pas_hibernation_err = 0;
+
+		list_for_each_entry(pas, &qcom_pas_list, node) {
+			ret = qcom_pas_unbound_add(&unbinding, pas->dev);
+			if (ret)
+				break;
+		}
+	}
+
+	/*
+	 * Not under the lock, which the remove callback takes. A device still
+	 * being probed holds its device lock, so this waits for it.
+	 */
+	if (!ret) {
+		list_for_each_entry(unbound, &unbinding, node)
+			device_release_driver(unbound->dev);
+	}
+
+	scoped_guard(mutex, &qcom_pas_list_lock) {
+		list_splice_tail_init(&unbinding, &qcom_pas_unbound_list);
+		if (!ret)
+			ret = qcom_pas_hibernation_err;
+	}
+
+	if (ret)
+		return ret;
+
+	/* Keep only those which lost their driver along the way */
+	list_for_each_entry_safe(unbound, tmp, &qcom_pas_rebind_list, node) {
+		if (!unbound->dev->driver)
+			continue;
+		list_del(&unbound->node);
+		put_device(unbound->dev);
+		kfree(unbound);
+	}
+
+	return 0;
+}
+
+static void qcom_pas_hibernation_bind(void)
+{
+	struct qcom_pas_unbound *unbound, *tmp;
+	LIST_HEAD(binding);
+	int ret;
+
+	scoped_guard(mutex, &qcom_pas_list_lock) {
+		qcom_pas_hibernating = false;
+		list_splice_init(&qcom_pas_unbound_list, &binding);
+	}
+
+	list_for_each_entry_safe(unbound, tmp, &binding, node) {
+		ret = device_attach(unbound->dev);
+		if (ret < 0 && ret != -EPROBE_DEFER)
+			dev_err(unbound->dev, "failed to bind after hibernation: %d\n",
+				ret);
+
+		list_del(&unbound->node);
+		put_device(unbound->dev);
+		kfree(unbound);
+	}
+
+	/*
+	 * Binding the remote processors again binds the devices depending on
+	 * them again as well, but not necessarily those which depend on those
+	 * in turn: a device unbound before its supplier through a link of its
+	 * own, like a SoundWire controller using the clocks of a LPASS macro,
+	 * is not probed again when the supplier comes back. Give every device
+	 * that lost its driver another chance.
+	 */
+	list_for_each_entry_safe(unbound, tmp, &qcom_pas_rebind_list, node) {
+		if (!unbound->dev->driver) {
+			ret = device_attach(unbound->dev);
+			if (ret < 0 && ret != -EPROBE_DEFER)
+				dev_warn(unbound->dev, "failed to bind after hibernation: %d\n",
+					 ret);
+		}
+		list_del(&unbound->node);
+		put_device(unbound->dev);
+		kfree(unbound);
+	}
+}
+
+static int qcom_pas_pm_notify(struct notifier_block *nb, unsigned long action,
+			      void *data)
+{
+	int ret = 0;
+
+	switch (action) {
+	case PM_HIBERNATION_PREPARE:
+	case PM_RESTORE_PREPARE:
+		ret = qcom_pas_hibernation_unbind();
+		/* A notifier that fails is not told that the hibernation is over */
+		if (ret)
+			qcom_pas_hibernation_bind();
+		break;
+	case PM_POST_HIBERNATION:
+	case PM_POST_RESTORE:
+		qcom_pas_hibernation_bind();
+		break;
+	}
+
+	return notifier_from_errno(ret);
+}
+
+static struct notifier_block qcom_pas_pm_nb = {
+	.notifier_call = qcom_pas_pm_notify,
+};
+
 static int qcom_pas_probe(struct platform_device *pdev)
 {
 	const struct qcom_pas_data *desc;
@@ -1049,16 +1261,23 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	if (ret)
 		goto remove_ssr_sysmon;
 
-	ret = rproc_add(rproc);
+	ret = qcom_pas_list_add(pas);
 	if (ret)
 		goto remove_setup_tmd;
 
+	ret = rproc_add(rproc);
+	if (ret)
+		goto remove_from_list;
+
 	node = of_get_compatible_child(pdev->dev.of_node, "qcom,bam-dmux");
 	pas->bam_dmux = of_platform_device_create(node, NULL, &pdev->dev);
 	of_node_put(node);
 
 	return 0;
 
+remove_from_list:
+	scoped_guard(mutex, &qcom_pas_list_lock)
+		list_del(&pas->node);
 remove_setup_tmd:
 	if (pas->tmd_inst)
 		qmi_tmd_exit(pas->tmd_inst);
@@ -1084,10 +1303,36 @@ static int qcom_pas_probe(struct platform_device *pdev)
 static void qcom_pas_remove(struct platform_device *pdev)
 {
 	struct qcom_pas *pas = platform_get_drvdata(pdev);
+	bool hibernating;
+	int ret;
+
+	scoped_guard(mutex, &qcom_pas_list_lock) {
+		list_del(&pas->node);
+		hibernating = qcom_pas_hibernating;
+	}
 
 	if (pas->bam_dmux)
 		of_platform_device_destroy(&pas->bam_dmux->dev, NULL);
 
+	/*
+	 * A remote processor we attached to has to keep running across a
+	 * hibernation, there may be no firmware to start it again with. Let go
+	 * of it now that the devices depending on it are unbound, so that
+	 * rproc_del() does not stop it. If that fails, it is stopped below and
+	 * the hibernation is given up on.
+	 */
+	if (hibernating && pas->rproc->state == RPROC_ATTACHED) {
+		ret = rproc_detach(pas->rproc);
+		/* Someone else may still hold the remote processor */
+		if (!ret && pas->rproc->state == RPROC_ATTACHED)
+			ret = -EBUSY;
+		if (ret) {
+			dev_err(pas->dev, "failed to detach for hibernation: %d\n", ret);
+			scoped_guard(mutex, &qcom_pas_list_lock)
+				qcom_pas_hibernation_err = ret;
+		}
+	}
+
 	rproc_del(pas->rproc);
 
 	if (pas->tmd_inst)
@@ -2123,6 +2368,27 @@ static struct platform_driver qcom_pas_driver = {
 	},
 };
 
-module_platform_driver(qcom_pas_driver);
+static int __init qcom_pas_init(void)
+{
+	int ret;
+
+	ret = register_pm_notifier(&qcom_pas_pm_nb);
+	if (ret)
+		return ret;
+
+	ret = platform_driver_register(&qcom_pas_driver);
+	if (ret)
+		unregister_pm_notifier(&qcom_pas_pm_nb);
+
+	return ret;
+}
+module_init(qcom_pas_init);
+
+static void __exit qcom_pas_exit(void)
+{
+	platform_driver_unregister(&qcom_pas_driver);
+	unregister_pm_notifier(&qcom_pas_pm_nb);
+}
+module_exit(qcom_pas_exit);
 MODULE_DESCRIPTION("Qualcomm Peripheral Authentication Service remoteproc driver");
 MODULE_LICENSE("GPL v2");

-- 
2.54.0

