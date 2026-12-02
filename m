Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192064;
	b=zCBFgnXW1hkus25BT5mrfVEfDoW+21f5TgNMfbKVyhXKu1FuP2vhkqe/+y5rYDBmHxzy
	 gs0K7PJT8jV8T6+tOYXfrjvE0yftTO4ZIhMJA0/fbnyOaSd3pi5DpUk1tr/mHfr0BKOGx
	 RbFqKVq/cDwySXwmJ3RDbEWJrFxixL8TNFJmOgcPqOOIbfwGcvr0LstFaTwHSQloiUI6a
	 OEPIzjaBpAiysqYR+Xo7EXJpLSF13N4jBFI3zmLU9A27ao3nW7kN2kiIVXFAuWRV8gOth
	 294TKHnyc+22dZPoa/5Skhh6aZrb4xY4olM6IbwGLV1u5D3n7DXfEesEljuoaOan86w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192064;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eGzWpfnkkdX/w0vW8+lOnowuqu1VT+xj/UzKWtNbbcE=;
	b=pTDGsxV6DKscPSaEeHzLo5A6h1BqQGq8w3+azISlxqmDqVlOmQSLWCixFRRpVJUlQQX4
	 1DeubCAWNHolsp/10eGv0o4ScEyjaSoZAhYhYsGTLyS2Tvh7i4xlL0gmr5uY9+ogZPbsn
	 2W9j5r+ZGfXN1B5HbJj2JuU8XHsThhnp+tlnvaIXdfwxxpWjSek5MlMYqqgGTH9R/4oQH
	 62hxq3Kjp6+miVZ/S3Wng3bI9SAfv1ekGawJci1mq29Zf7Pe+xyaE0wtxiGWFIuT0fobB
	 rsJJhmEZEBleqwiWLNE/YPdli8T5Z/X9+4HzOb+ssLD1hlUMwcXmW4mLBy79GFEaEnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pGg6wu+l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xdo8Q3FQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EA4606A339
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 06:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90EA4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pGg6wu+l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xdo8Q3FQ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u5VW327211
	for <linux-pm@vger.kernel.org>; Wed, 2 Dec 2026 06:14:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eGzWpfnkkdX/w0vW8+lOnowuqu1VT+xj/UzKWtNbbcE=; b=pGg6wu+l0Uy1xej+
	UlQOySGEAbe6PSI2a38E4hENVM9I3PAsjCGkDiqBn9pU4mn5xPMhqtTD+y5S3n82
	Maboy6ScbH15dKXzpZ/ATEyzsC6iie7e07HEYrlRibxKe+3rLvASwtypcUEOPl7D
	Ui/rAoXXpspyvg/vzkVVKDtN/M6wEPi4ZPBZJUO/N8GwE2Y73/pzX5EACeCNr66+
	OJmOpRh+xI8vz3mc2SZHLBJByjBF9mqN+Xg2dPGiQ5WfmIetg10LlgEs3CfWOyvN
	CI+ul5gXOIigxUYToc+EXDV3lYwtvH3NEckcymy/A0jhNKOXeo7fbdUxnRsVCXPR
	2/bWRQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kya3c8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 06:14:22 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30c58d35c0aso1765529eec.0
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 22:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796192062; x=1796796862; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eGzWpfnkkdX/w0vW8+lOnowuqu1VT+xj/UzKWtNbbcE=;
        b=Xdo8Q3FQ7UG8VShEXRjSumxVowJsKI1vzrQJxE0IKEqYl2PxVxForeCPY/gJDDqGp5
         a750m15PjTzFF9iB8nIyMez0q4kud8a3AT/dcftN+LxDNopIxXOsKuKS3Wa12zR0xWMN
         9/Mdtg/jrqFcJoZATZBhbZR4W9EcrzFihX/EP2NXV0rPM/pBPiSDg29MTvLEjviua3pT
         BS73XfEt2bHP9EwsjSu/P1FN+I0h6vg8ZZIE8+7kBLf3Ev+I0eZjL645JbF+qR1viZ5x
         srNqz4p9aXaoXRCeibda5tZUt5sbWbqXJUtePmgUQ8xWjbSEtkbR2RT9vFw9Mw1JGZfg
         lbfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192062; x=1796796862;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eGzWpfnkkdX/w0vW8+lOnowuqu1VT+xj/UzKWtNbbcE=;
        b=XKSbvcTmNYycaY068ikh3CPWZrlyG4aEk3h8ka9Y0ysqwTBe/Wr2bQUuk9hJLGXOhn
         YKDDYpcwMU7MZOyVr5exSFrM4KGpJP9ZNerIPvg4KXRGURSNbpaWoykVAv0WgoIMT8Se
         lP5NuuFnDNX1U5s/DKIhLXB3la5A3XnTHUucNpvju61xzP+0wXjh9Qtdmp6hBwsSOQCd
         s4dDiHC/dg1/zKfMRwXv6OQ/7Ab4DG+NVjIfn3qVO1df8gMBsi1ovq2otAXCxucPbsxe
         LYNo/8TZTqLeizUoAjQcnOip8fkiS9uGvq7kjCH6kgIFVKrwx29kBYyb4xzXWrvmzM+w
         t4oQ==
X-Forwarded-Encrypted: i=1; AL+hErHDv4d7y3md0B7DObQw0/Km12bp+7+bbcb9rmHULdTNlr1kFkBiuvdc7XLwJdqmL5oum1/WBNMOUA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+T/6jL4Sd80wAI3KHRwXIiVuR8sIXJwvrku3Ds9H+NCs03RWPI
	D36yqdxyCYSb6BY+nugQX3yi6zGiFWWi99D5/RYKlqNhL26RAiIAFMK+gYKiLNI2W+5FkpiRMQW
	nIQSaE4dr0bpZiGRh4xbtrus9ZkejXyWdSYDgcOt1+HcaTAM9M8XR0aAtV8XcFg==
X-Gm-Gg: AZFdTZf2Jfv1v6BaUpwGbeK7HuFoBdupTZE9OHB0CcWDHYhEzf/heaPQOte/U/DRXc9
	bhjY76nVc6p0FNDlFNVw4KIWS18AFBRdaJkTRa4VAUxOmRkhFBkro7SLaM0Bzd94DCwZar3t6bZ
	e/I3E/hrSQLCC8bPLCUL0V0UMYqiRJ0ceJ/s6ZxM/OG5etWFg5vK57suo+R3kE7HurXsja4Fmd7
	U0A14dQwLErhbQNqghgbH63Zeyw8IdstVuLqFXHfwgJTxq1fOgPxefr87DT1sgWbDVLvvJiZ5SH
	c/cWd4Ql8FPSZrRX0SftsPopNXAdMro/BpPtSL8KkiHNudo8c23Fozn8uLcWDhros2QaChFSoRH
	RJXhdWlo30FumjQMSPXuy8Cpt0KFUBY/7k2LnBWEersz1XDYIHPgr+2gw5L2YLyr0xzuCwxQG
X-Received: by 2002:a05:7300:6025:b0:384:cea9:a109 with SMTP id 5a478bee46e88-3856925debfmr60679124eec.0.1796192062122;
        Tue, 01 Dec 2026 22:14:22 -0800 (PST)
X-Received: by 2002:a05:7300:6025:b0:384:cea9:a109 with SMTP id 5a478bee46e88-3856925debfmr60679052eec.0.1796192061383;
        Tue, 01 Dec 2026 22:14:21 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm127308756eec.26.2026.12.01.22.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:14:21 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 11:44:04 +0530
Subject: [PATCH 2/3] power: sequencing: pcie-m2: Add QCC2072 BT PCI device
 ID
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
Message-Id: <20261202-b4-qcc2072-aux-v1-2-9e43386e5417@oss.qualcomm.com>
References: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
In-Reply-To: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, quic_chezhou@quicinc.com,
        cheng.jiang@oss.qualcomm.com, shuai.zhang@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, xiuzhuo.shang@oss.qualcomm.com,
        mengshi.wu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
        Vivek Sahu <vivek.sahu@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fb73e cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NI1D9o_0yyRGku4bACMA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX8vjNLDuVxxgJ
 kbHY15v3tJUZv0imGSZT8N++GVsbI23K4gerpjj7JT6ihooZSsrjvJee2yJ043jk9v+C4w7cPAo
 yRosJuTXLh9m6UvSdsuaflY7bFf3SUA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXzsAGc7mzj8f2
 7YlcFzaPwCKF/JsuxUbYvFmp/e3MVzAp/XHhNuE/UqQ8Kvx01zkHr7xacps4TDvpyCLGHw0X8R7
 q9NAG2jo+0lQZHFMHTjsYqXDFMFBftBviXd7LRNGvplTC7Vk83+QsWyH3IMnP2X5VSwlEkeB/jA
 m7eCKThR7rF0a+M10auW2uvY1p3A06ntOhBo0nBm6SxjFK/mB3Mmyq/rnUUntmTAwxXWiKCWBet
 qwHW+a/kefG1jXpASa+ZyNLlf34Q4ScMMWZ3Qlg9gW7fRnW9MnvI0px+BM/GjUovQyIYFXTskSC
 5p33l457DjW8hz9hshHsrY9Y/QHmlM12Ssb61YxqOgO/9uR7kgcCdwo6hcjLYirYd3EvnWCq44Q
 99/5skGMaMCE5LkINuCgE5c4nlf39y80YbSMYuhvFh43xbujuAdWem1IAK5lC6aRkhxe81OL5r4
 6mwZggmge9kY8PM5ZKw==
X-Proofpoint-ORIG-GUID: uGKMmM0E6wmSzlzrzLwteCBCQF1uxPVQ
X-Proofpoint-GUID: uGKMmM0E6wmSzlzrzLwteCBCQF1uxPVQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

Add the Qualcomm QCC2072 Bluetooth device (PCI ID 0x1112) to the
pwrseq_m2_pci_ids table so that the M.2 power sequencer creates the
auxiliary device for its BT interface on enumeration. The driver data is
the auxiliary device name that the Bluetooth driver matches.

No devicetree binding or compatible is needed since the Bluetooth
function is instantiated as an auxiliary device and not as a devicetree
node.

This is why an earlier version of this change, which stored a
"qcom,qcc2072-bt" compatible as the driver data, was reverted: the
compatible was an undocumented devicetree ABI. The name used here lives
only in the kernel and is not a devicetree compatible.

Link: https://lore.kernel.org/all/9cc5af16-d95e-4f10-8b4a-5e29c136079c@kernel.org/
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
[wei: rework for the auxiliary device based instantiation]
Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
 drivers/power/sequencing/pwrseq-pcie-m2.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/power/sequencing/pwrseq-pcie-m2.c
index 3ff21fa33e3e..e11bf5a28b0d 100644
--- a/drivers/power/sequencing/pwrseq-pcie-m2.c
+++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
@@ -242,6 +242,8 @@ static const struct pci_device_id pwrseq_m2_pci_ids[] = {
 	  .driver_data = (kernel_ulong_t)"wcn7850-bt" },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1107, PCI_VENDOR_ID_FOXCONN, 0xe0ee),
 	  .driver_data = (kernel_ulong_t)"wcn7850-bt" },
+	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1112),
+	  .driver_data = (kernel_ulong_t)"qcc2072-bt" },
 	{ } /* Sentinel */
 };
 

-- 
2.34.1

