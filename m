Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239239;
	b=V12l3zuI06SUn7Oqp+3IcFk5e7vlOAfHlgWe3I/Zoh4uMVRLBKzSlq6njb3rhvmTzP1a
	 mwqcq2QfyXdPkybaYfTC1bG83rLzT6+wQF+QIxLFmUSFGqBs1FggIRvh2iaCGjJxn43qs
	 crPUSYc635dRprZwM9ImHjESzUW2g7LTLSpAS57Fcfnkevq35yE7nukZUZpf+C4JtqrNf
	 iKXxwuF64DLjlTfgrv8lFoFTffEwHE1MfTKTxs+CVA5yWcbqapxtyJpinPfYGqIWRGslu
	 kh9vEXOoren/T6DtjMyC1xBCh1BAU+PhnfaM5wOshcy8c3qsan3ZhFpTAO2HLlyVNrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239239;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wNmBQ3yKl9fOshnhz6I6CKtJhHlgbjXk6F0+YnV0Sf0=;
	b=mGLE/J52MHSUOLDGCmVJ3dMf3tQ9sdE6ry5+fK7lriXuFFuOcSuCQkXXs0YjUkZCydr9
	 8VH4AwPG4yzpm8tYhfXNYd18gSHUCKtUcO6+ctCMAz5U8KnmTXKJYDIlW9ficjpPPyzyU
	 gfm5ZhT4IZPH/GO6WGrWrZATF3ky5ay5TK6OIKvH9xqjeybGSGDt9uK+XH8Ras41eHCbR
	 fH16eYxqjNGsL4erxXAZR/x0uvwmsd7WCipAyx3cTuEvlN/Zf3I40DwhjuGGKmWdwM7nj
	 TJ5bfY233vw2kZY/FXHzVL28Kv0/YysXwdF9wN7WYVyf/U+1gT+luDHXU0PUS7FvK8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LgIQw2qu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLucARlM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E449606A329
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 09:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E449606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LgIQw2qu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLucARlM
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VMa31449874
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 09:07:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=wNmBQ3yKl9fOshnhz6I6CK
	tJhHlgbjXk6F0+YnV0Sf0=; b=LgIQw2qu6zD/IBWvG6K6VbJo3AMsD/5qJj7u87
	Zibp84olcNG63IF7moC7n18iiqtPqz2EeTCa6KNATY+BtQqiwOEwW/BneOwFPLwr
	uR1nD3VQyiEKNZyqPTaKjUsK4bpjqRVCvUVlvEpR2DZ6bZFFqirPIwsyfeD5X935
	b/kiLfEzNGQvR9xSmsI0v26uTxLP/kaJGopRAOAqDFFFSnWxCxjdoxdFDQpv70P6
	tOUIjADWATw4uJLnPkDJn4u6APUbIypZFFwjumLJagZIa0ygVcWnA12bg+QJRRGS
	FhaUX89KhSuM2T3QWXEVV7ymFIUDOzFWJAZUgROHfj5952Jg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfhd88c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 09:07:17 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc450e6dc2so2127977137.2
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 01:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797239237; x=1797844037; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wNmBQ3yKl9fOshnhz6I6CKtJhHlgbjXk6F0+YnV0Sf0=;
        b=RLucARlM1vd5VEa3UiZk92XG4VH7Lw++tKIP8ozeYqXqMzPE8o8gsKr1g9K23RjqwJ
         qwsrTJo6yHrlNw5Vw0aRvc5dytsG2qPoWcaBnPw2AHfpWCB6VxRVr7FUQdPLCw/EqJtX
         udUT3jPQAGIz7riIv+HFXrl5v+tLSafM4sYY+NzrtE0jh5yjd+qISEimUfAuZJUpuaQq
         kpNeT0BfSmdNl36JZC1NasvH/JOuEFcA8Ti+z8jerAWCUGpqSA1qfWIDfCtDITs9o9AH
         VN8G6Vazg5A5OTIDuHFHVqp4sm5Qasr1nPUbb7cK/YOYMSBuBQTLFo02LR2bS9D+Uu+i
         Jw6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239237; x=1797844037;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wNmBQ3yKl9fOshnhz6I6CKtJhHlgbjXk6F0+YnV0Sf0=;
        b=feviKtU6RVcPh4YmTFOAIh4CkLjn+bh12ITczeugoO0bQt6Rk2CXsZP94YDU10F3Yj
         5C2ZqnXlQ7x9YGqzW+7IRxm9X7nl432e64fLzoyBy08aYxr3wcHuP2V7E+NSB2/c1QdH
         heQ0Tu+zcdkm4K3Y4RyjFyGZ7R6qGPUnGC2v2z0aHj9yjAc1daxB8ZAr4SQUhBTnlu5v
         BxQes+Iam+ML9ylx9uIZdSI9gbAHd6zOwhSkJdBfIe/IyHUXyHYy0xbKFzasLFgb/6kj
         8ojGFhZ85TV924JliNxtzr3vCfxhDDynjl+8H7XtVilp+Sh5hM/Z7rjM8DfaaV/VIl4/
         +55w==
X-Forwarded-Encrypted: i=1; AL+hErFy0plV/ht1X7fP3jUx1NQiPCLGDHSbOfmYMQ7E7ve4kGqgdD6Ys6geOmz6Sic9YMNrt9+Nh9ZYTg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/cGPuzIzHMakuCxobsSm+jbNRcEjLwdDXrCzlwp5cTECw4DoJ
	h+Yk3zFtRXV9hcJYbYETHl5bKQkW8at9UlVLoKEOdUNxOby2DUrIu4AUV83nsD7VC0qOEl0NfQ/
	vJOc6s7vbcwNcaPn9uRbz+0udpMGcYUwyMh85NVHXyssMtzUTrfhW5OXoY7sJ3q5FCYiFVg==
X-Gm-Gg: AZFdTZdgrxw3xbp3PssbJFT0qfoBmfK1KJ/GMEm+dK93UeC+IYbRunun2kuI4To19Aj
	e7n3/odyNjjcFV/jMhccEzor2pWM2/o52gPOLD/XssFvNibeHbXIz90uI9L+CkW97pMn8Y9XZsP
	Bq/01atP4KMadGVHojuxjQe2kaKg+DoyVIhgeD2yJW2OfCdNFo05F1R2v999XPuY/C0dmAqa/8/
	5SyYPS5N72TQWZ6Ksvj5ceN8YeDdWhTGOs0ee2dwxh4nJDwyzdgExa54Qk62lJEU0MlkzEerBMt
	RuOZW18tjLlVI6PY6zzpvR/aEMKpPbIEGm3odg41voElYQuASzvhXe1MqWixMGwGjrXwtjFn2Io
	69ozT4xjgsn2e2waYUXRiy/EhMsiqRTbtAFPPTHpWEKVlT3rIFXtpaHPDv5hm8GZlcvuJqgO7fb
	RfoJ+Y47wjoknJ
X-Received: by 2002:a05:6102:644e:b0:7db:dd6:36d7 with SMTP id ada2fe7eead31-7db88d1fb71mr3458853137.23.1797239237428;
        Mon, 14 Dec 2026 01:07:17 -0800 (PST)
X-Received: by 2002:a05:6102:644e:b0:7db:dd6:36d7 with SMTP id ada2fe7eead31-7db88d1fb71mr3458839137.23.1797239236938;
        Mon, 14 Dec 2026 01:07:16 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a152790sm8959281f8f.5.2026.12.14.01.07.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:07:16 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:07:12 +0100
Subject: [PATCH v2] dt-bindings: interconnect: qcom,bwmon: document the
 Seca CPU BWMON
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
Message-Id: <20261214-seca-bwmon-v2-1-ca0ee4ee690c@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAL+xH2sC/22MQQ6CMBBFr0JmbQlTKFZX3sOwKHWQJpZiR6uGc
 Hcrazc/eT95bwGm6IjhWCwQKTl2YcogdwXY0UxXEu6SGWQlW5SIgska0b98mETbK6WbwdZVqyA
 Lc6TBvbfYucs8On6E+NnaCX/v30xCgYIOpJTV9R4bfQrM5f1pbjZ4X+aBbl3XL1r5r0urAAAA
X-Change-ID: 20261211-seca-bwmon-6b5584fc3065
To: Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1348;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=jUp2VJ+mkvzEDpGwuyiB/wEa4WlU3vYzP42XfWG66Do=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrH7HDhehf0qaLenNG6i2CY2bW3RBxMinnpnWhG
 dasjjBOkVSJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCax+xwwAKCRAFnS7L/zaE
 wyjwD/9CyeavZHC0JhiIYZMg+IOQ14x0iyJKa/7uMrlnzgcVCejsk30Mm9tagOfYXcCefBkNaE5
 kDgSUx2JQ+O2h6VvIkvHiz4ipsx+OynhSIe7vJvjcl63BqYRe80KuF8E/od9Qi9tbgp575ApQvj
 acV3YQwDCzFEJejKmVA3uG1OatrPUUlWLcuZ9ACkmYxDMV2+MBTCuzZgGsBS81wQrfBeOtAoHXe
 kJlcHAeH89ksz3TD/xqB6v9DiyMN9aFpCXWAXPOFux8/A5JoHKrJmofehJ8NOsRW5Cuo52A3/vM
 kchAQ5nex2x/VQfbgb8JwhqSRGCfHp8A006h0U1gyH9BcEu4pCZh5YLLD1VmYry5OiVYxd8yC5w
 +3eZ98+9udILXVWXioOjrUJ5E91I+MXUmhoGdZsJUnIVyzgYNND2UgaWpPXrCi0DMAtMPr2RZB5
 NEWl84X5BRIV1zuZQelAnHcnj7TXjhBI1kQMWV7P9mXhpPTBdjxxst/DJ5fneSRKyJpAZc+7QhT
 NB2jyQ1dUKL4HLi09aOvy6yffDG8JPleM+w++AUaNjjJaWNBHIsvtODVte0Rx5OKKUtMT2uCacR
 Nc9TKPxg9BDSv2WKWl1DdTW7d6xPATeIdPr1aUWu1D2KSLb8m9yYQCkTZSIFRVlqQW0z5s0CCZx
 H+diyZKDMv05d+w==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX+0xtlmj6D9Qg
 72AvN8Hp3494OoC19wKVT/7CP7iKfao473YufJ9CCq7S+cfqoUiYEjK/3rqJBnpCPSAIwbI2XUA
 I12svjfXMyA4M3u4UnQDsKUIgWnDldy1aH3X9NIxn0ZO1h735CbSZjkbUtoo9EVW7hrK3XaMUzs
 0ECHcWzflOKxWuNx+jNf1EbKEQ8HNjorn/9rpsP4vkmWO9oadl7i7uMc1W9stMKCTdPzIbEuAXR
 QeCTGeY8pwteOftfzecVjLK6XN7vsYqf1CMWX0+HQV8nLWQCp6D5cJhGrsMoU1E7k0OGLsYPFQy
 kwn85AXBBnz2HY62mJkqz4u5d2GkmpZUzc+kTPKGHb8rgHu/x3M+EQHQch/TovrES1lnHPt+VPC
 jfu1szggp13pWIjZGef9lXkywim3q1AoWS56btcTolQ+JBgV8ivuBvw3khxhVbmjQJWC6CDSeyJ
 jEi2jzuLakhUjuUtHqQ==
X-Proofpoint-GUID: 0UPRu9zzr1L7ZLEjkJBAnpSpp19tRQ1Z
X-Proofpoint-ORIG-GUID: 0UPRu9zzr1L7ZLEjkJBAnpSpp19tRQ1Z
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1fb1c6 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=ZXySzrh9GhvuFQLzXqIA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX4+l2zB+Bcoj8
 wVCyrF3xLSj9gqAcR1Ri/lc9I34I6aU0pcnzQfvmJRTFJHoMVVZOukZ+Ti8VpdmdWUyXDVOkpXA
 N3qAQX+R0tils1yU7Ajn98lWyO6vXpw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140036

Document the CPU bandwidth monitors on the Qualcomm Seca platform.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v2:
- Put the new compatible in correct alphabetical order
- Link to v1: https://patch.msgid.link/20261211-seca-bwmon-v1-1-e9e55c837148@oss.qualcomm.com
---
 Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
index 0f7f512fd66debeff999daae9ae20af571c24e5d..49edaedb5720bfea0364f1c5de90f00fea8e0727 100644
--- a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
+++ b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
@@ -39,6 +39,7 @@ properties:
               - qcom,sc7280-cpu-bwmon
               - qcom,sc8280xp-cpu-bwmon
               - qcom,sdm845-cpu-bwmon
+              - qcom,seca-cpu-bwmon
               - qcom,sm6115-cpu-bwmon
               - qcom,sm6350-llcc-bwmon
               - qcom,sm8250-cpu-bwmon

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261211-seca-bwmon-6b5584fc3065

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

