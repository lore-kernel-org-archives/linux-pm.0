Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221018;
	b=EGwaQTC2szr4QG99wzG8+A2lPXaqj6PeMMlFa6azFe55czFOH92vwDfsHMII9XEuse0h
	 3yKdWKr9yI5zvw/rSk1JbAvyQVmFSx9Q4mIJmTfAXdyOvmryA4twYtitYaVkOPDud7K90
	 VxSP/Ec240/S+xeCGZVf+IQekbvqCjxFELk1V6xiL7X5MjtsPfy1bM1eBp62ZfpdzT23j
	 n/ogJx4tdkL3ME4f2iBGEl6BSB65SL9yaTgB70VDZozm1e7YBuxOHK9S01cM8zA6TYw1n
	 i9f70OKDcZWGe5AUc+hZs7nxUdLBkozpW9ra1RuE0bzDlnW5pIuSHLnnlsxf/U1pB1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Txx4RtiBk4B74fdIa2j0oTV+yrQBx8y50oiy9fpXyLM=;
	b=rJlMCIwenS3ipj8mRbDtwvZPs44xr/OXYwoiDbOm4oo+DKM0HjHBJTaDmj9W2ajglkL+
	 gPXOJJnWUThCuhRj7LbP66A8F6xI/xSFASueM08aac/xLOHJ1YwOBGSCs3BrFtSR+v4YY
	 KIvIIa18N6lWfXs0nCxNjW8pup0XCdp1wtwyRsx3u9x/sYmX9cN2wpACgMXD+t+XmkFLB
	 wSs1NrG1sGqedPwJudbmBRL5AQipm0S0YSNJCwgjVna2Z/ckB2xVr96fCVZwzslzfbqBt
	 7p6BJxIgeewsHZKuVmDCIG9ty+n58vo4zXUVVzqwZn64S9AjjZs2A07IiSczZHiSZcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRYo3mWd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gG11p0Vq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D04A606A6A6
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 14:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D04A606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRYo3mWd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gG11p0Vq
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AB6IC3653789
	for <linux-pm@vger.kernel.org>; Wed, 2 Dec 2026 14:16:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Txx4RtiBk4B74fdIa2j0oTV+yrQBx8y50oiy9fpXyLM=; b=nRYo3mWdz8J3gppg
	fABRrdSYfw7ZUx+KztYde6rOKSiUGofR00sSGfFqL3CwGDLJStjVP1GiR7Vwgy3q
	9MsljuE0apTEbEB84mZOIuMGklP1UJBCYnYu+QK99HhfDt2q+rWnXb4Mc7gek611
	nmamBVXcZ/R3E60d/bmRaiOShkLotzOZr1NP/BtDKS0TshJypfXvscY24KdGpbdH
	x70QOXZufgLRNqhfw5Q7NJQwDd17BOCCYt26VCMstuVbaWKWtIUvYQYO3faAznqd
	9bMNKGAMwmd+4B1ghZx7+YnWr1NMxoco24pNraGTGSYKQuzRng/63D/LpIBxP9rt
	eijtaQ==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx0vwc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 14:16:57 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b35b88aa94so171884677b3.3
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 06:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796221016; x=1796825816; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Txx4RtiBk4B74fdIa2j0oTV+yrQBx8y50oiy9fpXyLM=;
        b=gG11p0Vq3FuBSDyjD+NxVI/owq5XN/CAzEm5TxupR6cPLPTR0nq3q0cGKMc5xxE8tE
         nw6ELbBA1fPIbKGVK96nTHUnfeI0jgK5kGdmyLcIde/ySgJnnH02NVHJzk1wggoyV8Q5
         41aK466X32Ds2hnz3ozahF0O6Hwhl6vmqbig37AunjBfvGCuOgfr6+NGwt3MAKqxTZb3
         lZW6ImkLrtqaLMuw7UteRE2lwYUmmbyMQ3NRkXzucOy8XqyxRy8w2E1SEjAL8p583Z3z
         Ouz6/2AgZl/UXSFtNDEiUn42ONZBVGgeMK53w7VdP4vmrHUWxq9GLk7grm9SnTitLa4g
         NzQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221016; x=1796825816;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Txx4RtiBk4B74fdIa2j0oTV+yrQBx8y50oiy9fpXyLM=;
        b=Fu1dbVtNMCTUDNH4T0qKtfMfwXyyJ3Y8kDS2o44wjVUPQXkcuyXakLnddqIfp3oMJ9
         g8SWtZ0yertsOVDtfKA8LLChz0nsHw77ojDy8/j34L7iDOVYuOrbIA9xIu44wFANVxGn
         ST3JJD4m0uY/t+r0ISi6x3vA9ZrA1CVIYSmKtsCb71juC0SdpXAezoKVwBN6rhHK5hh6
         FD3pmg7QAuOkJzhsspgOk8EWo6EICQo5VfO/OWCA9bVh4Pwo1r69y6TXVSJVkYF7lSNS
         adYx1TLJFBMzmOVgJ6RJNTK9exAYSWOfQk1WtxcKLeInOLvmT7Q48CW+JG3XJZ3jW4Ix
         /+Xw==
X-Forwarded-Encrypted: i=1; AL+hErEo5eWCYAfY3kzJlRenvJr9o8YlWGuNlg64xlN4B8HFcvjPmUL/ak1XySWYIOjdM217BfEj9If0Rw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/7e2PS3vKG20H8qjbSJWAh5EPf3kQanF3N6TvUyO9FzoGm1qBZ
	gRdPliFeUrEZ35r1gxbKc++f7xWXhUVD/uPn+TrzOmq4DXOawWauIs7RTet7GIT+SBZ1h5tEIYL
	MFq3rVjyNOe9fUcvQ11Rg/MBuGAlu8iQnnymjcdOPPgm4Mk/hMA3v04+yE3K8eg==
X-Gm-Gg: AZFdTZd3h7fdTQ4HOR67JyooayU9plloWzzEtrfpjmIz/emIzC5q1X5akSBQIdB4LBI
	1DgtWQ/iwBbRKc9CA7jAwQI31P6ciuHz4v+rjbqm6UJKVtxgm3inCF5eNqO/YzJiLJs2r0O4j9k
	FcQDTOlPh1GlOrhmgAihaZJrIENELJqGGw70ZhWyeEQSn3DQpI7oSvhpEyhMNBAgMjmeLH2PM/+
	ds/Q0pRO0WemsCl6nMLRLAJnMhtiWMg7qxcuO4W5KeSBdvpLGKMCGGVLulJW2pfcWDsEYPRq4up
	4/Qu+NkogVv3yGz9hpqC9srza2y1PVtsxHHMjo+AplV2wIYkAI2rF4evu+1fXK+0gJpEOhUX6GX
	18Ibdr2bgFBWyrnCce5d7lrjMwhulKqBJ1RBpSvm+KIju8HlXqCEgyk+ARPAyhOvMiWEqoB4udk
	bGnA==
X-Received: by 2002:a05:690c:7209:b0:8b4:ce6e:c4da with SMTP id 00721157ae682-8b52031af04mr153014207b3.5.1796221015970;
        Wed, 02 Dec 2026 06:16:55 -0800 (PST)
X-Received: by 2002:a05:690c:7209:b0:8b4:ce6e:c4da with SMTP id 00721157ae682-8b52031af04mr153014047b3.5.1796221015305;
        Wed, 02 Dec 2026 06:16:55 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fec7sm73688041f8f.26.2026.12.02.06.16.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:16:54 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:16:48 +0100
Subject: [PATCH v2 1/2] dt-bindings: interconnect: qcom: document the RPMh
 Network-On-Chip interconnect for Seca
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
Message-Id: <20261202-seca-interconnects-v2-1-627c7b0cc232@oss.qualcomm.com>
References: <20261202-seca-interconnects-v2-0-627c7b0cc232@oss.qualcomm.com>
In-Reply-To: <20261202-seca-interconnects-v2-0-627c7b0cc232@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=10951;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=6izSlMrP5Suq45hR+eFxmrVU0KPKkkWUGgSKVvjrZgo=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrEChTHMndFmQhxM92fIEsqwnA+IwKCzHjLDlLo
 +Kb+QgEi5yJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxAoUwAKCRAFnS7L/zaE
 w9yfEACEYCQknxJQfnPrqPhe5Pp0cQ5zCBrLxzrUKvMB6FJM3NE81noWMY0ZdykK6FnPhZEJBRe
 HlfwxW7pyC2SbAkVU3TupvRa3Jxi1lA2VMdMOhK/Lw07Dc4CKMQfJMX0hPGbQzmYif4/sproioD
 PIeA74h8gVQDUdP9AjozRrMREDY64fHbjTx46YqVT+PHBWdynCdhseY8XURK3jhz+ZJ5le9jPbY
 E5NI7y2pRKGFjDthMQsrxQzvVt7IHQTcEHZaGm9gbxr1aNRzAHJhTmevhrkYhkJsxpUEkn0ZmNX
 d2Bh3hLVDOPqCKgZcNLjVvsPaOAyeDOC0nbJ8hYkXZb+UWoijJO4onrLMGuGuCYYa3Nm3qoNh0i
 b4p6E2UfwF2gexNGRR3tk7q3BBw0jNGxuVlDG19zmhHFFobsyUuwTvK4974gXm55kjS2voEEZRl
 Joaz1haFghvdvmnkwMpT25x46nAP2t9ESb1Q56OO0cXzfil2Rh2JBcnDO7W7dhOBzG9f9qOXeZ8
 TVER+d3gO5MLABTAHLSXrrhTF2VGU8veYQ5HMyJAFA+nPAE9wdhxbAOU3P14zG4nnVnv+IffOau
 m0y+tCgFbLcK5f5dwD47Jl/Az65/WgH2E+edAeXfAYIAPPkiAZ/oQ571WKmvRby8XfdYyzPCuBu
 s3dJAjF836xwZgA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b102859 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=3iBkzdyq5BflhM-Rd2wA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: jfz5lWBkqDSxXiEjOPozK5bTKjWy-oZL
X-Proofpoint-ORIG-GUID: jfz5lWBkqDSxXiEjOPozK5bTKjWy-oZL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfXzjUTBWFMUtsI
 rXBUnV8M5zrdpW45jf8tg6ZKIk1yzVd6MdmvuXsWnTMIgRq5AXUWPVQEcoonmalad//KPMaC0uN
 +pjF03COnWfS1BfAojtHkHtl8S1tGkI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfXyoUntvEzIScY
 t4YcbiIB7znvcGaXLRNF6sv3OgeqdREFux5QipTfHqaVfGmqXeFwQUxNu28SbVJtA5sDcZt2Jzh
 0wLW+crMmznR+e1U/PdCRGgNQpTfRKy2bRM0UKDuQTYyNK1PNBvH8s2sbFkKzn4AVHjmEm6W5T/
 pQGUGkCaphXfL++LyHZGQ7Vyhk46SFd2aFXYt81+NqPsqeroSyfO+eAw274EeR501YyQ9HGlX0D
 rhHgqU57CoZ/+DCYHlfkU/0yDh8UtaJgHpBLv41pPvQ88rSeN4aJJluZDljXl8GuLIFWhTV9Cf8
 CIRj4zXbtC253SjsipyGLUgg9anGF6bqWVE2hfScpLbeKdrN+ovTrrbm4DCcheZNj5d97bJkEkF
 PFFnv/N1gS2OguIqK4EQNhL9Hq0ilKzV1Ljuw4klvffyjslfh8LYY1nQ4n/iX16dYegkHAWj7Cl
 lNoIb9dHXDTjWk9/cOA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020056

Document the RPMh Network-On-Chip Interconnect of the Qualcomm Seca
platform.

Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 .../bindings/interconnect/qcom,seca-rpmh.yaml      | 164 ++++++++++++++++++
 include/dt-bindings/interconnect/qcom,seca-rpmh.h  | 191 +++++++++++++++++++++
 2 files changed, 355 insertions(+)

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,seca-rpmh.yaml b/Documentation/devicetree/bindings/interconnect/qcom,seca-rpmh.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..987bb53ad71820ed10f9cfdf9f25bfbef47a5861
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,seca-rpmh.yaml
@@ -0,0 +1,164 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,seca-rpmh.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm RPMh Network-On-Chip Interconnect on Seca SoCs
+
+maintainers:
+  - Bartosz Golaszewski <brgl@kernel.org>
+
+description: |
+  RPMh interconnect providers support system bandwidth requirements through
+  RPMh hardware accelerators known as Bus Clock Manager (BCM). The provider is
+  able to communicate with the BCM through the Resource State Coordinator (RSC)
+  associated with each execution environment. Provider nodes must point to at
+  least one RPMh device child node pertaining to their RSC and each provider
+  can map to multiple RPMh resources.
+
+  See also: include/dt-bindings/interconnect/qcom,seca-rpmh.h
+
+properties:
+  compatible:
+    enum:
+      - qcom,seca-aggre1-noc
+      - qcom,seca-aggre1-noc-tile
+      - qcom,seca-aggre2-noc
+      - qcom,seca-aggre2-noc-tile
+      - qcom,seca-clk-virt
+      - qcom,seca-cnoc-cfg
+      - qcom,seca-cnoc-main
+      - qcom,seca-hpass-ag-noc
+      - qcom,seca-hscnoc
+      - qcom,seca-mc-virt
+      - qcom,seca-mmss-noc-hf
+      - qcom,seca-mmss-noc-sf
+      - qcom,seca-nsp-data-noc-0
+      - qcom,seca-nsp-data-noc-1
+      - qcom,seca-pcie-cfg
+      - qcom,seca-pcie-data-inbound
+      - qcom,seca-pcie-data-outbound
+      - qcom,seca-system-noc
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    minItems: 1
+    maxItems: 3
+
+required:
+  - compatible
+
+allOf:
+  - $ref: qcom,rpmh-common.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,seca-clk-virt
+              - qcom,seca-mc-virt
+    then:
+      properties:
+        reg: false
+    else:
+      required:
+        - reg
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,seca-aggre1-noc
+    then:
+      properties:
+        clocks:
+          items:
+            - description: aggre USB2 AXI clock
+            - description: aggre USB3 PRIM AXI clock
+            - description: aggre USB3 SEC AXI clock
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,seca-aggre1-noc-tile
+    then:
+      properties:
+        clocks:
+          items:
+            - description: aggre UFS 0 PHY AXI clock
+            - description: aggre UFS 1 PHY AXI clock
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,seca-aggre2-noc
+    then:
+      properties:
+        clocks:
+          items:
+            - description: RPMH CC IPA clock
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,seca-aggre2-noc-tile
+    then:
+      properties:
+        clocks:
+          items:
+            - description: aggre EMAC AXI clock
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,seca-aggre1-noc
+              - qcom,seca-aggre1-noc-tile
+              - qcom,seca-aggre2-noc
+    then:
+      required:
+        - clocks
+
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - qcom,seca-aggre1-noc
+                - qcom,seca-aggre1-noc-tile
+                - qcom,seca-aggre2-noc
+                - qcom,seca-aggre2-noc-tile
+    then:
+      properties:
+        clocks: false
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    clk_virt: interconnect-clk-virt {
+      compatible = "qcom,seca-clk-virt";
+      #interconnect-cells = <2>;
+      qcom,bcm-voters = <&apps_bcm_voter>;
+    };
+
+    aggre1_noc_tile: interconnect@1720000 {
+      compatible = "qcom,seca-aggre1-noc-tile";
+      reg = <0x01720000 0x23400>;
+      #interconnect-cells = <2>;
+      qcom,bcm-voters = <&apps_bcm_voter>;
+      clocks = <&nw_gcc_aggre_noc_ufs_0_phy_axi_clk>,
+               <&nw_gcc_aggre_noc_ufs_1_phy_axi_clk>;
+    };
diff --git a/include/dt-bindings/interconnect/qcom,seca-rpmh.h b/include/dt-bindings/interconnect/qcom,seca-rpmh.h
new file mode 100644
index 0000000000000000000000000000000000000000..d72b5d385269e4b576aa3f04b6a112ea237ef08e
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,seca-rpmh.h
@@ -0,0 +1,191 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_SECA_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_SECA_H
+
+#define MASTER_QUP_2				0
+#define MASTER_CRYPTO_CORE0			1
+#define MASTER_CRYPTO_CORE1			2
+#define MASTER_CRYPTO_CORE2			3
+#define MASTER_SDCC_4				4
+#define MASTER_USB2				5
+#define MASTER_USB3_0				6
+#define MASTER_USB3_1				7
+#define SLAVE_A1NOC_SNOC			8
+
+#define MASTER_QSPI_0				0
+#define MASTER_QUP_0				1
+#define MASTER_QUP_1				2
+#define MASTER_QUP_3				3
+#define MASTER_UFS_MEM				4
+#define SLAVE_A1NOC_HSCNOC			5
+
+#define MASTER_IPA				0
+#define MASTER_SOCCP_AGGR_NOC			1
+#define MASTER_QDSS_ETR				2
+#define MASTER_QDSS_ETR_1			3
+#define SLAVE_A2NOC_SNOC			4
+
+#define MASTER_EMAC_0				0
+#define MASTER_EMAC_1				1
+#define SLAVE_A2NOC_HSCNOC			2
+
+#define MASTER_QUP_CORE_0			0
+#define MASTER_QUP_CORE_1			1
+#define MASTER_QUP_CORE_2			2
+#define MASTER_QUP_CORE_3			3
+#define SLAVE_QUP_CORE_0			4
+#define SLAVE_QUP_CORE_1			5
+#define SLAVE_QUP_CORE_2			6
+#define SLAVE_QUP_CORE_3			7
+
+#define MASTER_CNOC_CFG				0
+#define SLAVE_PS_ETH_0				1
+#define SLAVE_PS_ETH_1				2
+#define SLAVE_SHS_SERVER			3
+#define SLAVE_AHB2PHY_0				4
+#define SLAVE_AHB2PHY_1				5
+#define SLAVE_AHB2PHY_3				6
+#define SLAVE_AHB2PHY_ETH_0			7
+#define SLAVE_AHB2PHY_ETH_1			8
+#define SLAVE_CAMERA_CFG			9
+#define SLAVE_CLK_CTL				10
+#define SLAVE_CRYPTO_0_CFG			11
+#define SLAVE_CRYPTO_1_CFG			12
+#define SLAVE_CRYPTO_2_CFG			13
+#define SLAVE_DISPLAY_1_CFG			14
+#define SLAVE_DISPLAY_CFG			15
+#define SLAVE_DPRX0				16
+#define SLAVE_EVA_CFG				17
+#define SLAVE_GFX3D_CFG				18
+#define SLAVE_I2C				19
+#define SLAVE_IMEM_CFG				20
+#define SLAVE_MCW_PCIE				21
+#define SLAVE_MM_RSCC				22
+#define SLAVE_NE_CLK_CTL			23
+#define SLAVE_NSPSS0_CFG			24
+#define SLAVE_NSPSS1_CFG			25
+#define SLAVE_NW_CLK_CTL			26
+#define SLAVE_PRNG				27
+#define SLAVE_QDSS_CFG				28
+#define SLAVE_QSPI_0				29
+#define SLAVE_QUP_0				30
+#define SLAVE_QUP_3				31
+#define SLAVE_QUP_1				32
+#define SLAVE_QUP_2				33
+#define SLAVE_SAFEDMA_CFG			34
+#define SLAVE_SDCC_4				35
+#define SLAVE_SE_CLK_CTL			36
+#define SLAVE_TCSR				37
+#define SLAVE_TLMM				38
+#define SLAVE_TSC_CFG				39
+#define SLAVE_UFS_MEM_CFG			40
+#define SLAVE_USB2				41
+#define SLAVE_USB3_0				42
+#define SLAVE_USB3_1				43
+#define SLAVE_VENUS_CFG				44
+#define SLAVE_COMPUTENOC_CFG			45
+#define SLAVE_PCIE_NOC_CFG			46
+#define SLAVE_QTC_CFG				47
+#define SLAVE_QDSS_STM				48
+#define SLAVE_SYS_TCU0_CFG			49
+#define SLAVE_SYS_TCU1_CFG			50
+#define SLAVE_SYS_TCU2_CFG			51
+
+#define MASTER_MM_RSCC				0
+#define MASTER_HSCNOC_CNOC			1
+#define SLAVE_AOSS				2
+#define SLAVE_HBCU				3
+#define SLAVE_IPA_CFG				4
+#define SLAVE_IPC_ROUTER_CFG			5
+#define SLAVE_SOCCP				6
+#define SLAVE_TME_CFG				7
+#define SLAVE_PCIE_DMA				8
+#define SLAVE_CNOC_CFG				9
+#define SLAVE_DDRSS_CFG				10
+#define SLAVE_IMEM				11
+
+#define MASTER_HPASS_PROC_0			0
+#define MASTER_HPASS_PROC_1			1
+#define MASTER_HPASS_PROC_2			2
+#define SLAVE_HPASS_AGNOC_AUDIO			3
+
+#define MASTER_GPU_TCU				0
+#define MASTER_QTC_TCU				1
+#define MASTER_SYS_TCU_0			2
+#define MASTER_SYS_TCU_1			3
+#define MASTER_SYS_TCU_2			4
+#define MASTER_APPSS_PROC			5
+#define MASTER_A1NOC_TILE_HSCNOC		6
+#define MASTER_A2NOC_TILE_HSCNOC		7
+#define MASTER_GFX3D				8
+#define MASTER_HPASS_AUDIO_HSCNOC		9
+#define MASTER_MNOC_HF_MEM_NOC			10
+#define MASTER_MNOC_SF_MEM_NOC			11
+#define MASTER_NSP0_HSCNOC			12
+#define MASTER_NSP1_HSCNOC			13
+#define MASTER_ANOC_PCIE_GEM_NOC		14
+#define MASTER_SNOC_SF_MEM_NOC			15
+#define MASTER_GIC				16
+#define SLAVE_HSCNOC_CNOC			17
+#define SLAVE_LLCC				18
+#define SLAVE_MEM_NOC_PCIE_SNOC			19
+
+#define MASTER_LLCC				0
+#define SLAVE_EBI1				1
+
+#define MASTER_CAMNOC_HF			0
+#define MASTER_DPRX0				1
+#define MASTER_MDP0				2
+#define MASTER_MDP1				3
+#define SLAVE_MNOC_HF_MEM_NOC			4
+
+#define MASTER_CAMNOC_NRT_ICP_SF		0
+#define MASTER_CAMNOC_RT_CDM_SF			1
+#define MASTER_CAMNOC_SF			2
+#define MASTER_VIDEO_CV_PROC			3
+#define MASTER_VIDEO_EVA			4
+#define MASTER_VIDEO_MVP0			5
+#define MASTER_VIDEO_V_PROC			6
+#define SLAVE_MNOC_SF_MEM_NOC			7
+
+#define MASTER_NSP0_PROC			0
+#define SLAVE_NSP0_HSC_NOC			1
+
+#define MASTER_NSP1_PROC			0
+#define SLAVE_NSP1_HSC_NOC			1
+
+#define MASTER_PCIE_NOC_CFG			0
+#define SLAVE_PCIE_AHB2PHY_CFG			1
+#define SLAVE_PCIE_CFG_0			2
+#define SLAVE_PCIE_CFG_1			3
+#define SLAVE_PCIE_CFG_2			4
+#define SLAVE_PCIE_CFG_3			5
+#define SLAVE_PCIE_DMA_0_CFG			6
+
+#define MASTER_PCIE_DMA_0			0
+#define MASTER_PCIE_0				1
+#define MASTER_PCIE_1				2
+#define MASTER_PCIE_2				3
+#define MASTER_PCIE_3				4
+#define SLAVE_PCIE_HSCNOC			5
+#define SLAVE_PCIE_OBNOC_DMA			6
+
+#define MASTER_CNOC_PCIE_DMA			0
+#define MASTER_ANOC_PCIE_HSCNOC			1
+#define MASTER_PCIE_IBNOC_DMA			2
+#define SLAVE_PCIE_DMA_0			3
+#define SLAVE_PCIE_0				4
+#define SLAVE_PCIE_1				5
+#define SLAVE_PCIE_2				6
+#define SLAVE_PCIE_3				7
+
+#define MASTER_A1NOC_SNOC			0
+#define MASTER_A2NOC_SNOC			1
+#define MASTER_SAFE_DMA				2
+#define SLAVE_SNOC_HSCNOC_SF			3
+
+#endif

-- 
2.47.3

