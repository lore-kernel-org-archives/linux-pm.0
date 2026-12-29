Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566290;
	b=AuqaDw1iNvGrEy1PHqboEkH+NNR74rHHUDaPInMAgpTbFoBW7xfh2Z8VlCOLaURVeN+H
	 1ay7Radeyan8yVm5E6g+EzmUTgoOHQ9peW0eycUJk4hY2rPJXRF4hx75iIjxCLlq7UMg3
	 C3TyF+weVQWgbuCX7lhJarpYDjSshf5+V4w89Ua6gmzk0F7ap3mGPPNnjeGOVyBjlFYGf
	 JpdkQpRoTNuhqv0vgCLr6PtWZV49kdIUXzuTzU5vw1soiAx8p9d/4UdotRJqo58I2haQU
	 Lp4Fo8wG18RhrDmeSf2PpSEy1ID5JbLw540Ad840zJf63IbOxXcJcGkm8pGP4iB7o/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566290;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LpwXxvC5QlRLm2uRJEHfSo8SVJOqeOYH5NNCsXbpK78=;
	b=1LolWP1TrWdwgewOeY+wWM1SIkBpVSgZxDKUB4sjbxMh/vkYQcdocaxATHl47yCpt9xQ
	 JR8IzZbdD6BUawjfGB73JZPo3j3gdrNe+fLBPE2a0BW0am2qS9YhJZx81xnVQosnH9Wgt
	 gCTv6Pmr4k0IZf9Fd+Em39n/zcUd4K44u3VxATt1ieCd0L0+Oyp31MbnxhqBcaP0Ma9FW
	 b8ck2bvTqYB5N1I6JKhphTdYs2MypVWY0intGOvMsHnzQKo1zNDzBt3rlxrZcU1u/QrpK
	 dL7wfCTBkAKAMDIzA+cTI6/g7Pu/HC6Q0MaL9AGE/HwvXjmJksMgYp7IAk9WKvOPbmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WQ4WsmHH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=POHX5+eJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A79606A69E
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A79606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WQ4WsmHH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=POHX5+eJ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBLUB409816
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LpwXxvC5QlRLm2uRJEHfSo8SVJOqeOYH5NNCsXbpK78=; b=WQ4WsmHHallCaOhU
	TbpEcecV613y7+fXcy7cj4UAeRN2UzCxM9YUs3ZGFlXoAzY6+5I3CRBOI1ljGlEU
	Pptab7Otda+bm7MnMhO+EDmRPy/nkvy6JVsyQZCUXz6oxQhsSvsjCGlOHNX2MX0r
	SSLRyUIX6joBJa12k9NAWvG5HMPfXX1oglwq4JV8cy2KxjMhi2+p8MohI4CZL3MP
	koPlPPgdNJrYTBqpAqGvfXJzA0IIDWyjBj64RGRvmlv3ry/MnIDQcooLyR5mq3uE
	0THuk8aJQcAg6Gc7/2GoftuK+10hi6cY4Y8R9RAkKMaUSNcTRSQE3LTcPeJ4wiJj
	vuxpoQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89gfmv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9545d18b186so718173185a.2
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 09:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798566287; x=1799171087; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LpwXxvC5QlRLm2uRJEHfSo8SVJOqeOYH5NNCsXbpK78=;
        b=POHX5+eJxYO/mgopfHpkJEK0keH0nj4H0i3QW2H6DZh7gdCTTH0fJzhXht0rPc+sLj
         R95gmtFd72TVpuWtzDAsPU/2aq5U63aFjrnyS2yK4WTQ3L5bq+x4K7V56G+rb18VuwVN
         CXmNJnJFw/Uc4j4XwYO/DX1t1j8J4VAe50Iqr/ZTyBqkd3r1rnyvgWqORsuAfwZJGpGu
         y+R21rKzlU+hHbSGbOlQ+/GX94XgWIIVRD3YHcZuI8OBJCwNSJ1i6E6HplpXVcxHFJ7p
         ROk4tRpTYC56VcalrQXJ8ipRhZlEbr910An9KoLTc8HZiybf47uj9k1335z8r+Ikp10Z
         CJCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566287; x=1799171087;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LpwXxvC5QlRLm2uRJEHfSo8SVJOqeOYH5NNCsXbpK78=;
        b=DcysztQ5NGrfKpBxiU3E9RNJYc7eAaWQirnVRJSpT0KnuAWU4ly4l+uWT7MLqcOwnD
         TtzifVf4BK5J6ShslTlbRkf3BeCFfHmzSuBhzuJqcEt/MdIXwGtP8leG7h6iC2HnJju+
         Rmb6GKw2T7FyB8MkWpmeQ6DPInmIV9QsgpbLaL9F3GsCuhKQ8C5jzOd/klZ2U1eixfHd
         h9xnL39LCB/jX5lUSI54ffeQT6bEjNEbcNKO9/G53cVRRIIM8f/wUaS9wFmDHeUyEt1a
         o1NZaX6yGQUlCvTY9nkf5f6rsxjt8PGDHcyUmpHLdV9tuI3JVa/Nnxm3BUcslf6s4CtS
         qb0A==
X-Forwarded-Encrypted: i=1; AL+hErHcmQnfG0pEkx9gyPf4MCdE7CWqSAkOKZooaQyGOJ1EL/oMSt7R9EmB01mjRv9BA5M70ib06dgdSQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFrP4keoKpOT0LHO3AD9U5+FLAfVSN5YlaD1oUzL7w3vUBaEM9y
	oEJjRYkELu0kWJb+xje9P4iEP/bZzKbna8NEcAW7BfJ7Dp754ExVKziGNL+gD/VlSeUjzxXKctn
	aIzcXiq0eMcQNzogJoz7YkM79E9mXESNVRQtt3ulazwqAgvZ9QfVDs1OafrwVGA==
X-Gm-Gg: AZFdTZdrXmRBLz98KRycusPxtJSSen0NsH0UEgecEgb096A2fKQ0X+F1kkmZ+xqrYYP
	eMMnFBpn31sQxowaOOKe0ltVdVVeRNVNr5jyAVgvodNewWMbXBvssaE6CQY+PPg5Rpdh4glDMF3
	z6WX7bejTXuPpjALukNcaFYBlNP7CdMH5hf3ZN2kRfM1EGWBk3r2suGD29rQW2pjr9vI/0scTZH
	mibb1ZI5hRh2rpLRIO5wLfK1FBELbvm5ZRQ2bX0bN/MfeNJUdMw4Gq0fnE8huR2x2d62ntJei3n
	lWXEilyMhzsPtXhfppAhBHQYBEOBhEfroZM2e0ZbiSzxn9Z1WEu3q2UyQFFQvRmC11aTRBN1hJO
	ylXVGqbzp2ZNCIbXWRDH0Tm2S8HeKLHVZpGyQxreluTmxArJXIMp1FRHKwN0jsU9Qe+wn6uBBq9
	5JKZHnZozu8vxqKD3BY2wfGvuVXJOev4Ka9YmI1GDn6WXpMxtDEomshyBimQSlsi6KSJLO0Mq9
X-Received: by 2002:a05:620a:461e:b0:949:7acd:3c37 with SMTP id af79cd13be357-9562ba34309mr4357921385a.66.1798566286734;
        Tue, 29 Dec 2026 09:44:46 -0800 (PST)
X-Received: by 2002:a05:620a:461e:b0:949:7acd:3c37 with SMTP id af79cd13be357-9562ba34309mr4357916985a.66.1798566286179;
        Tue, 29 Dec 2026 09:44:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c755fac11dsm177544e87.34.2026.12.29.09.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:44:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:44:21 +0200
Subject: [PATCH v3 5/6] arm64: dts: qcom: msm8998: add interconnects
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
Message-Id: <20261229-msm8998-icc-v3-5-2a9e88f2cf4c@oss.qualcomm.com>
References: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
In-Reply-To: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vladimir Kanishchev <grenudi@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=19885;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=iHaElqD2nPz1NCg8Xyiotkm73v/eRBtGvtomv3Fg9q8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM/GAVFcUnlyvyCOWY9ArZAAlh9iVcmMXET7wk
 VuNxKLXYdqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPxgAAKCRCLPIo+Aiko
 1WrYB/9kWolM5Fj5nwypNTMK13s+1Mwl3jHFEzIiv29BtsPsCtbXmaxpoI6MvSVohL8A5z5+XWw
 qlCj+bzbDQ+MRdT4P+eVDNAAZLuZTZxGa0vY9AET6w5tC0VPwEoOT7/B9AQ/2yoKGk+BA9RqdZh
 s+fwquPverbuG4vJLWoaKSnO6eQcNwDHnzbuASUtZB4fP9xMzMk9T4ClOve2EtnWSufy0dmOrtd
 DZsf3I/PykPs37EMsvuez4aHQhIdasllmGQfkYmy6KmFJ0j30XEGzExDClNTaa84Ro+8ydxPU7f
 tlxsUPURqRZJZ54he7PW6pfduCU9OfmPKzSOpb31+rui10J8
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX6b8uV6sSnh4U
 lE8gpFOtNrfxp9OP6oCpMT24PotHkGxle3M9awUEiq4VFqr2P7NZZZGqZUlQPu3snEQqajf5nHu
 bUODLABSyObXjxNICnjnII8E8NlRnbkpOPbwpnt1x7qhcuemAmsdtMNRoOULVXCM8fBp2X2ft1d
 xuwwkFlzQ8ua20S8Q933zpe56IGnH7x16Hc+XjAFhcL92D9zB001gZufhMsxEP4wGcOItDhl+TB
 DVQYyZd2KM8LSIZCUkP9SOhBBAxsVOA8kYl1tTMo4lMavX+15RvmoZuw8EdFINU8T6jkqT5fDtn
 OfHzSc36mnlr8mCIIqGfCiq+AR8BJ+isNO4NK+OtRpdtgr7VSGY74c1l9EevvuYnqXkwscKhDGf
 hIhjCoIEqivaxmhDCtWjpz3ed4t6NNgNQZ+Iqz02bIyt9pmmzHz9HVpXoGpQ0qBLS6qpUqKvO6U
 +okjGoFqutOFAoYnR5w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX4Rkum9FqMBVU
 jaxNqml8I1D0869UHeRwb8+1Q7hPEfyiijFtdt7hFQGgmHu8ohuEVz+Jodq6UEnFbPp0SSEBOO3
 coR5ImsN4Zpb91pHdZPzMAoMAGTF/yI=
X-Proofpoint-GUID: b_xnCcifQA-ozEXQIQ2M0S9wAH5cMcOs
X-Proofpoint-ORIG-GUID: b_xnCcifQA-ozEXQIQ2M0S9wAH5cMcOs
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b33f18f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=Q75F-h9UVi4ZVwkjt50A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290070

MSM8998 has an interconnect provider driver, but the SoC device tree
describes neither the NoC devices it binds to nor the paths of their
consumers.  Nothing votes for DDR or config bandwidth, the NoC bus
clocks stay at their boot rates, and masters such as MDSS or UFS run on
whatever the bootloader left behind.

Add the eight NoC nodes.  The AHB MMSS NoC shares its register space
with the MMSS NoC and is described as its child.  The A1NoC and A2NoC
register ranges are shrunk compared to the downstream ones, which
overlap the SMMU and the MMSS NoC respectively.

Add the interconnect paths for the GPU, MDSS, Venus, PCIe, UFS, USB,
SDHC2 and the BLSP I2C and SPI controllers.

The GPU and SDHC2 drivers get their paths through the OPP core, which
ignores them unless the OPP table carries bandwidth.  Add the peak
bandwidth the vendor kernel votes for each GPU level, and give SDHC2 an
OPP table with the vendor votes of its data path and the CX level the
vendor GCC requires for each rate.  Like the vendor kernel, SDHC2 votes
no CPU to SDHC config path.

The Venus driver needs an MSM8998 bandwidth table to vote for more than
a token bandwidth on its path; it will be submitted separately.

Vote the data paths with RPM_ALWAYS_TAG: the masters keep running while
the CPUs sleep, and an active-only vote would let the RPM drop the DDR
and NoC clocks under them.  The CPU paths to the configuration slaves
are idle then, so vote them with RPM_ACTIVE_TAG.

The clamshell devices (msm8998-clamshell.dtsi) disable the MMCC to keep
the firmware framebuffer alive, so the MMSS NoC never probes and the
providers never reach sync_state, keeping the boot votes.  This will be
fixed together with getting the display to work on those devices.

Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8998.dtsi | 227 ++++++++++++++++++++++++++++++++++
 1 file changed, 227 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8998.dtsi b/arch/arm64/boot/dts/qcom/msm8998.dtsi
index bd8b69e323e1..bf9dcecd8981 100644
--- a/arch/arm64/boot/dts/qcom/msm8998.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8998.dtsi
@@ -8,6 +8,8 @@
 #include <dt-bindings/clock/qcom,mmcc-msm8998.h>
 #include <dt-bindings/clock/qcom,rpmcc.h>
 #include <dt-bindings/firmware/qcom,scm.h>
+#include <dt-bindings/interconnect/qcom,msm8998.h>
+#include <dt-bindings/interconnect/qcom,rpm-icc.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
 #include <dt-bindings/gpio/gpio.h>
 
@@ -859,6 +861,13 @@ qusb2_hstx_trim: hstx-trim@23a {
 			};
 		};
 
+		bimc: interconnect@1008300 {
+			compatible = "qcom,msm8998-bimc";
+			reg = <0x01008300 0x77d00>;
+
+			#interconnect-cells = <2>;
+		};
+
 		tsens0: thermal@10ab000 {
 			compatible = "qcom,msm8998-tsens", "qcom,tsens-v2";
 			reg = <0x010ab000 0x1000>, /* TM */
@@ -881,6 +890,42 @@ tsens1: thermal@10ae000 {
 			#thermal-sensor-cells = <1>;
 		};
 
+		cnoc: interconnect@1500000 {
+			compatible = "qcom,msm8998-cnoc";
+			reg = <0x01500000 0x10000>;
+
+			clocks = <&gcc GCC_CFG_NOC_USB3_AXI_CLK>;
+			clock-names = "iface";
+
+			#interconnect-cells = <2>;
+		};
+
+		snoc: interconnect@1620000 {
+			compatible = "qcom,msm8998-snoc";
+			reg = <0x01620000 0x40000>;
+
+			clocks = <&gcc GCC_MMSS_SYS_NOC_AXI_CLK>;
+			clock-names = "iface";
+
+			#interconnect-cells = <2>;
+		};
+
+		a1noc: interconnect@1660000 {
+			compatible = "qcom,msm8998-a1noc";
+			reg = <0x01660000 0x20000>;
+
+			clocks = <&gcc GCC_AGGRE1_UFS_AXI_CLK>,
+				 <&gcc GCC_UFS_AXI_CLK>,
+				 <&gcc GCC_AGGRE1_USB3_AXI_CLK>,
+				 <&gcc GCC_BLSP2_AHB_CLK>;
+			clock-names = "aggre1_ufs_axi",
+				      "ufs_axi",
+				      "usb_axi",
+				      "blsp2_ahb";
+
+			#interconnect-cells = <2>;
+		};
+
 		anoc1_smmu: iommu@1680000 {
 			compatible = "qcom,msm8998-smmu-v2", "qcom,smmu-v2";
 			reg = <0x01680000 0x10000>;
@@ -915,6 +960,43 @@ anoc2_smmu: iommu@16c0000 {
 				<GIC_SPI 465 IRQ_TYPE_EDGE_RISING>;
 		};
 
+		a2noc: interconnect@1700000 {
+			compatible = "qcom,msm8998-a2noc";
+			reg = <0x01700000 0x40000>;
+
+			clocks = <&gcc GCC_SDCC2_AHB_CLK>,
+				 <&gcc GCC_SDCC4_AHB_CLK>,
+				 <&gcc GCC_BLSP1_AHB_CLK>,
+				 <&rpmcc RPM_SMD_IPA_CLK>;
+			clock-names = "sdcc2_ahb",
+				      "sdcc4_ahb",
+				      "blsp1_ahb",
+				      "ipa";
+
+			#interconnect-cells = <2>;
+		};
+
+		mnoc: interconnect@1740000 {
+			compatible = "qcom,msm8998-mnoc";
+			reg = <0x01740000 0x10000>;
+
+			clocks = <&mmcc MNOC_AHB_CLK>,
+				 <&mmcc MNOC_MAXI_CLK>;
+			clock-names = "iface",
+				      "mnoc_bus";
+
+			#interconnect-cells = <2>;
+
+			mnoc_ahb: interconnect {
+				compatible = "qcom,msm8998-mnoc-ahb";
+
+				clocks = <&mmcc AHB_CLK_SRC>;
+				clock-names = "bus";
+
+				#interconnect-cells = <2>;
+			};
+		};
+
 		pcie0: pcie@1c00000 {
 			compatible = "qcom,pcie-msm8998", "qcom,pcie-msm8996";
 			reg = <0x01c00000 0x2000>,
@@ -933,6 +1015,12 @@ pcie0: pcie@1c00000 {
 			ranges = <0x01000000 0x0 0x00000000 0x1b200000 0x0 0x100000>,
 				 <0x02000000 0x0 0x1b300000 0x1b300000 0x0 0xd00000>;
 
+			interconnects = <&a1noc MASTER_PCIE_0 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>,
+					<&gnoc MASTER_APSS_PROC RPM_ACTIVE_TAG
+					 &snoc SLAVE_PCIE_0 RPM_ACTIVE_TAG>;
+			interconnect-names = "pcie-mem", "cpu-pcie";
+
 			#interrupt-cells = <1>;
 			interrupts = <GIC_SPI 405 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 406 IRQ_TYPE_LEVEL_HIGH>,
@@ -1012,6 +1100,12 @@ ufshc: ufshc@1da4000 {
 			compatible = "qcom,msm8998-ufshc", "qcom,ufshc", "jedec,ufs-2.0";
 			reg = <0x01da4000 0x2500>;
 			interrupts = <GIC_SPI 265 IRQ_TYPE_LEVEL_HIGH>;
+			interconnects = <&a1noc MASTER_UFS RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>,
+					<&gnoc MASTER_APSS_PROC RPM_ACTIVE_TAG
+					 &cnoc SLAVE_UFS_CFG RPM_ACTIVE_TAG>;
+			interconnect-names = "ufs-ddr", "cpu-ufs";
+
 			phys = <&ufsphy>;
 			phy-names = "ufsphy";
 			lanes-per-direction = <2>;
@@ -1541,6 +1635,10 @@ adreno_gpu: gpu@5000000 {
 				"rbcpr",
 				"core";
 
+			interconnects = <&bimc MASTER_OXILI RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
+			interconnect-names = "gfx-mem";
+
 			interrupts = <GIC_SPI 300 IRQ_TYPE_LEVEL_HIGH>;
 			iommus = <&adreno_smmu 0>;
 			operating-points-v2 = <&gpu_opp_table>;
@@ -1552,42 +1650,49 @@ gpu_opp_table: opp-table {
 				opp-710000097 {
 					opp-hz = /bits/ 64 <710000097>;
 					opp-level = <RPM_SMD_LEVEL_TURBO>;
+					opp-peak-kBps = <14432000>;
 					opp-supported-hw = <0xff>;
 				};
 
 				opp-670000048 {
 					opp-hz = /bits/ 64 <670000048>;
 					opp-level = <RPM_SMD_LEVEL_NOM_PLUS>;
+					opp-peak-kBps = <14432000>;
 					opp-supported-hw = <0xff>;
 				};
 
 				opp-596000097 {
 					opp-hz = /bits/ 64 <596000097>;
 					opp-level = <RPM_SMD_LEVEL_NOM>;
+					opp-peak-kBps = <12440000>;
 					opp-supported-hw = <0xff>;
 				};
 
 				opp-515000097 {
 					opp-hz = /bits/ 64 <515000097>;
 					opp-level = <RPM_SMD_LEVEL_SVS_PLUS>;
+					opp-peak-kBps = <12440000>;
 					opp-supported-hw = <0xff>;
 				};
 
 				opp-414000000 {
 					opp-hz = /bits/ 64 <414000000>;
 					opp-level = <RPM_SMD_LEVEL_SVS>;
+					opp-peak-kBps = <8136000>;
 					opp-supported-hw = <0xff>;
 				};
 
 				opp-342000000 {
 					opp-hz = /bits/ 64 <342000000>;
 					opp-level = <RPM_SMD_LEVEL_LOW_SVS>;
+					opp-peak-kBps = <6144000>;
 					opp-supported-hw = <0xff>;
 				};
 
 				opp-257000000 {
 					opp-hz = /bits/ 64 <257000000>;
 					opp-level = <RPM_SMD_LEVEL_MIN_SVS>;
+					opp-peak-kBps = <3296000>;
 					opp-supported-hw = <0xff>;
 				};
 			};
@@ -2195,6 +2300,12 @@ usb3: usb@a8f8800 {
 				      "sleep",
 				      "mock_utmi";
 
+			interconnects = <&a1noc MASTER_USB3 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>,
+					<&gnoc MASTER_APSS_PROC RPM_ACTIVE_TAG
+					 &cnoc SLAVE_USB3_0 RPM_ACTIVE_TAG>;
+			interconnect-names = "usb-ddr", "apps-usb";
+
 			assigned-clocks = <&gcc GCC_USB30_MOCK_UTMI_CLK>,
 					  <&gcc GCC_USB30_MASTER_CLK>;
 			assigned-clock-rates = <19200000>, <120000000>;
@@ -2274,12 +2385,57 @@ sdhc2: mmc@c0a4900 {
 				     <GIC_SPI 221 IRQ_TYPE_LEVEL_HIGH>;
 			interrupt-names = "hc_irq", "pwr_irq";
 
+			interconnects = <&a2noc MASTER_SDCC_2 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
+			interconnect-names = "sdhc-ddr";
+			operating-points-v2 = <&sdhc2_opp_table>;
+			power-domains = <&rpmpd RPMPD_VDDCX>;
+
 			clock-names = "iface", "core", "xo";
 			clocks = <&gcc GCC_SDCC2_AHB_CLK>,
 				 <&gcc GCC_SDCC2_APPS_CLK>,
 				 <&rpmcc RPM_SMD_XO_CLK_SRC>;
 			bus-width = <4>;
 			status = "disabled";
+
+			sdhc2_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-19200000 {
+					opp-hz = /bits/ 64 <19200000>;
+					required-opps = <&rpmpd_opp_svs>;
+					opp-peak-kBps = <3200>;
+					opp-avg-kBps = <1600>;
+				};
+
+				opp-25000000 {
+					opp-hz = /bits/ 64 <25000000>;
+					required-opps = <&rpmpd_opp_svs_plus>;
+					opp-peak-kBps = <160000>;
+					opp-avg-kBps = <80000>;
+				};
+
+				opp-50000000 {
+					opp-hz = /bits/ 64 <50000000>;
+					required-opps = <&rpmpd_opp_svs_plus>;
+					opp-peak-kBps = <400000>;
+					opp-avg-kBps = <200000>;
+				};
+
+				opp-100000000 {
+					opp-hz = /bits/ 64 <100000000>;
+					required-opps = <&rpmpd_opp_svs_plus>;
+					opp-peak-kBps = <400000>;
+					opp-avg-kBps = <200000>;
+				};
+
+				opp-200000000 {
+					opp-hz = /bits/ 64 <200000000>;
+					required-opps = <&rpmpd_opp_nom>;
+					opp-peak-kBps = <800000>;
+					opp-avg-kBps = <400000>;
+				};
+			};
 		};
 
 		blsp1_dma: dma-controller@c144000 {
@@ -2319,6 +2475,8 @@ blsp1_i2c1: i2c@c175000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp1_dma 6>, <&blsp1_dma 7>;
 			dma-names = "tx", "rx";
+			interconnects = <&a2noc MASTER_BLSP_1 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default", "sleep";
 			pinctrl-0 = <&blsp1_i2c1_default>;
 			pinctrl-1 = <&blsp1_i2c1_sleep>;
@@ -2339,6 +2497,8 @@ blsp1_i2c2: i2c@c176000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp1_dma 8>, <&blsp1_dma 9>;
 			dma-names = "tx", "rx";
+			interconnects = <&a2noc MASTER_BLSP_1 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default", "sleep";
 			pinctrl-0 = <&blsp1_i2c2_default>;
 			pinctrl-1 = <&blsp1_i2c2_sleep>;
@@ -2359,6 +2519,8 @@ blsp1_i2c3: i2c@c177000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp1_dma 10>, <&blsp1_dma 11>;
 			dma-names = "tx", "rx";
+			interconnects = <&a2noc MASTER_BLSP_1 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default", "sleep";
 			pinctrl-0 = <&blsp1_i2c3_default>;
 			pinctrl-1 = <&blsp1_i2c3_sleep>;
@@ -2379,6 +2541,8 @@ blsp1_i2c4: i2c@c178000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp1_dma 12>, <&blsp1_dma 13>;
 			dma-names = "tx", "rx";
+			interconnects = <&a2noc MASTER_BLSP_1 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default", "sleep";
 			pinctrl-0 = <&blsp1_i2c4_default>;
 			pinctrl-1 = <&blsp1_i2c4_sleep>;
@@ -2399,6 +2563,8 @@ blsp1_i2c5: i2c@c179000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp1_dma 14>, <&blsp1_dma 15>;
 			dma-names = "tx", "rx";
+			interconnects = <&a2noc MASTER_BLSP_1 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default", "sleep";
 			pinctrl-0 = <&blsp1_i2c5_default>;
 			pinctrl-1 = <&blsp1_i2c5_sleep>;
@@ -2419,6 +2585,8 @@ blsp1_i2c6: i2c@c17a000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp1_dma 16>, <&blsp1_dma 17>;
 			dma-names = "tx", "rx";
+			interconnects = <&a2noc MASTER_BLSP_1 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default", "sleep";
 			pinctrl-0 = <&blsp1_i2c6_default>;
 			pinctrl-1 = <&blsp1_i2c6_sleep>;
@@ -2439,6 +2607,8 @@ blsp1_spi1: spi@c175000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp1_dma 6>, <&blsp1_dma 7>;
 			dma-names = "tx", "rx";
+			interconnects = <&a2noc MASTER_BLSP_1 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default";
 			pinctrl-0 = <&blsp1_spi1_default>;
 
@@ -2457,6 +2627,8 @@ blsp1_spi2: spi@c176000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp1_dma 8>, <&blsp1_dma 9>;
 			dma-names = "tx", "rx";
+			interconnects = <&a2noc MASTER_BLSP_1 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default";
 			pinctrl-0 = <&blsp1_spi2_default>;
 
@@ -2475,6 +2647,8 @@ blsp1_spi3: spi@c177000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp1_dma 10>, <&blsp1_dma 11>;
 			dma-names = "tx", "rx";
+			interconnects = <&a2noc MASTER_BLSP_1 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default";
 			pinctrl-0 = <&blsp1_spi3_default>;
 
@@ -2493,6 +2667,8 @@ blsp1_spi4: spi@c178000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp1_dma 12>, <&blsp1_dma 13>;
 			dma-names = "tx", "rx";
+			interconnects = <&a2noc MASTER_BLSP_1 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default";
 			pinctrl-0 = <&blsp1_spi4_default>;
 
@@ -2511,6 +2687,8 @@ blsp1_spi5: spi@c179000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp1_dma 14>, <&blsp1_dma 15>;
 			dma-names = "tx", "rx";
+			interconnects = <&a2noc MASTER_BLSP_1 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default";
 			pinctrl-0 = <&blsp1_spi5_default>;
 
@@ -2529,6 +2707,8 @@ blsp1_spi6: spi@c17a000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp1_dma 16>, <&blsp1_dma 17>;
 			dma-names = "tx", "rx";
+			interconnects = <&a2noc MASTER_BLSP_1 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default";
 			pinctrl-0 = <&blsp1_spi6_default>;
 
@@ -2570,6 +2750,8 @@ blsp2_i2c1: i2c@c1b5000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp2_dma 6>, <&blsp2_dma 7>;
 			dma-names = "tx", "rx";
+			interconnects = <&a1noc MASTER_BLSP_2 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default", "sleep";
 			pinctrl-0 = <&blsp2_i2c1_default>;
 			pinctrl-1 = <&blsp2_i2c1_sleep>;
@@ -2590,6 +2772,8 @@ blsp2_i2c2: i2c@c1b6000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp2_dma 8>, <&blsp2_dma 9>;
 			dma-names = "tx", "rx";
+			interconnects = <&a1noc MASTER_BLSP_2 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default", "sleep";
 			pinctrl-0 = <&blsp2_i2c2_default>;
 			pinctrl-1 = <&blsp2_i2c2_sleep>;
@@ -2610,6 +2794,8 @@ blsp2_i2c3: i2c@c1b7000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp2_dma 10>, <&blsp2_dma 11>;
 			dma-names = "tx", "rx";
+			interconnects = <&a1noc MASTER_BLSP_2 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default", "sleep";
 			pinctrl-0 = <&blsp2_i2c3_default>;
 			pinctrl-1 = <&blsp2_i2c3_sleep>;
@@ -2630,6 +2816,8 @@ blsp2_i2c4: i2c@c1b8000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp2_dma 12>, <&blsp2_dma 13>;
 			dma-names = "tx", "rx";
+			interconnects = <&a1noc MASTER_BLSP_2 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default", "sleep";
 			pinctrl-0 = <&blsp2_i2c4_default>;
 			pinctrl-1 = <&blsp2_i2c4_sleep>;
@@ -2650,6 +2838,8 @@ blsp2_i2c5: i2c@c1b9000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp2_dma 14>, <&blsp2_dma 15>;
 			dma-names = "tx", "rx";
+			interconnects = <&a1noc MASTER_BLSP_2 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default", "sleep";
 			pinctrl-0 = <&blsp2_i2c5_default>;
 			pinctrl-1 = <&blsp2_i2c5_sleep>;
@@ -2670,6 +2860,8 @@ blsp2_i2c6: i2c@c1ba000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp2_dma 16>, <&blsp2_dma 17>;
 			dma-names = "tx", "rx";
+			interconnects = <&a1noc MASTER_BLSP_2 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default", "sleep";
 			pinctrl-0 = <&blsp2_i2c6_default>;
 			pinctrl-1 = <&blsp2_i2c6_sleep>;
@@ -2690,6 +2882,8 @@ blsp2_spi1: spi@c1b5000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp2_dma 6>, <&blsp2_dma 7>;
 			dma-names = "tx", "rx";
+			interconnects = <&a1noc MASTER_BLSP_2 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default";
 			pinctrl-0 = <&blsp2_spi1_default>;
 
@@ -2708,6 +2902,8 @@ blsp2_spi2: spi@c1b6000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp2_dma 8>, <&blsp2_dma 9>;
 			dma-names = "tx", "rx";
+			interconnects = <&a1noc MASTER_BLSP_2 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default";
 			pinctrl-0 = <&blsp2_spi2_default>;
 
@@ -2726,6 +2922,8 @@ blsp2_spi3: spi@c1b7000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp2_dma 10>, <&blsp2_dma 11>;
 			dma-names = "tx", "rx";
+			interconnects = <&a1noc MASTER_BLSP_2 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default";
 			pinctrl-0 = <&blsp2_spi3_default>;
 
@@ -2744,6 +2942,8 @@ blsp2_spi4: spi@c1b8000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp2_dma 12>, <&blsp2_dma 13>;
 			dma-names = "tx", "rx";
+			interconnects = <&a1noc MASTER_BLSP_2 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default";
 			pinctrl-0 = <&blsp2_spi4_default>;
 
@@ -2762,6 +2962,8 @@ blsp2_spi5: spi@c1b9000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp2_dma 14>, <&blsp2_dma 15>;
 			dma-names = "tx", "rx";
+			interconnects = <&a1noc MASTER_BLSP_2 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default";
 			pinctrl-0 = <&blsp2_spi5_default>;
 
@@ -2780,6 +2982,8 @@ blsp2_spi6: spi@c1ba000 {
 			clock-names = "core", "iface";
 			dmas = <&blsp2_dma 16>, <&blsp2_dma 17>;
 			dma-names = "tx", "rx";
+			interconnects = <&a1noc MASTER_BLSP_2 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
 			pinctrl-names = "default";
 			pinctrl-0 = <&blsp2_spi6_default>;
 
@@ -2833,6 +3037,16 @@ mdss: display-subsystem@c900000 {
 				      "bus",
 				      "core";
 
+			interconnects = <&mnoc MASTER_MDP_P0 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>,
+					<&mnoc MASTER_MDP_P1 RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>,
+					<&gnoc MASTER_APSS_PROC RPM_ACTIVE_TAG
+					 &mnoc_ahb SLAVE_DISPLAY_CFG RPM_ACTIVE_TAG>;
+			interconnect-names = "mdp0-mem",
+					     "mdp1-mem",
+					     "cpu-cfg";
+
 			power-domains = <&mmcc MDSS_GDSC>;
 			iommus = <&mmss_smmu 0>;
 
@@ -3181,6 +3395,12 @@ venus: video-codec@cc00000 {
 				 <&mmcc VIDEO_AXI_CLK>,
 				 <&mmcc VIDEO_MAXI_CLK>;
 			clock-names = "core", "iface", "bus", "mbus";
+
+			interconnects = <&mnoc MASTER_VENUS RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>,
+					<&gnoc MASTER_APSS_PROC RPM_ACTIVE_TAG
+					 &mnoc_ahb SLAVE_VENUS_CFG RPM_ACTIVE_TAG>;
+			interconnect-names = "video-mem", "cpu-cfg";
 			iommus = <&mmss_smmu 0x400>,
 				 <&mmss_smmu 0x401>,
 				 <&mmss_smmu 0x40a>,
@@ -3290,6 +3510,13 @@ glink-edge {
 			};
 		};
 
+		gnoc: interconnect@17900000 {
+			compatible = "qcom,msm8998-gnoc";
+			reg = <0x17900000 0x10000>;
+
+			#interconnect-cells = <2>;
+		};
+
 		apcs_glb: mailbox@17911000 {
 			compatible = "qcom,msm8998-apcs-hmss-global",
 				     "qcom,msm8994-apcs-kpss-global";

-- 
2.47.3

