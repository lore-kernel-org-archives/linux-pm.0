Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015344;
	b=rdXDpojNbeEnyxYIVTEQ0lHoHM0LkeWp6c6hSTmyk4QXamQPZoop6GrJsxZ6I6eauHIN
	 7Qrmmtgx6TLh+x4fOy2moKfVUzhs/nfnuYqZ69K5Okpt04wgZ7fbS70tP3MpPbBHceOXw
	 iUgC6BU8TOubFYg7QjCJ1TkKMfzuAx56C3rFKvbRN8GGGsMznnnsacJbpxf2nieHExHxZ
	 dt67I63lXarzY6NK4WLiPiTm5FQpdW9TMl5kye+AkQsDagtyChFrRH3Maq+aNluze6SQ2
	 SBjdzYkFjxRRPhokDZWjogmPXjrYRfcgYKfwiHvTY8FN820d/NYFNrJVkcwUD+0u3vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015344;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cXrsk4o22IT8wm0aHonqign+Z84RKCN/d9jG6djQYsM=;
	b=3SpcGz7Y+9n+o5gMnXjv963AwKTNpVEQyqkbAV39C1yaBOM8/dsMfZGI19FibhPFBpq1
	 PC5zt+lPdJ3eHecmEGIPERyBMsGqoeRsNlACZx4jcts6fKcRhzGicR33yunNsBwawrg7p
	 8hqXh2Ay/nmhXsnmaAdcmxfnKMiGPDSO1C2CwaUIXb6kXKZbOD21wLX9REMIr8b2ZynIY
	 Ju7KTQebtJZbcdf89RoM742I3P791GUUboYA1nqXOc/Jmpg6PljwvmObmW4muZI93QW4O
	 bOW+rrbgpQC3CQAA9JRZhuLS/zp5QM0c+MyE17aY+jOaHPI+kaBLIgPg9llmNI0RV3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TSnMtq8O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITp7J0pQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0588D606A33A
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 08:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0588D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TSnMtq8O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITp7J0pQ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pEqm2160392
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 08:42:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cXrsk4o22IT8wm0aHonqign+Z84RKCN/d9jG6djQYsM=; b=TSnMtq8O/FJKe0Ge
	U289AMiGSIBH7SW52tm6AJDgik4mRYwt5TWGYw8R5tq1vaT/fhyXOyu124To5Df0
	7FNIIuPJtaJnNvsXnn5/Q81nd8P/i/hJ5Rm4ynn+ZWhKZxljHvmT6D0I3OxZKN7Z
	jCvurpgwklxpDVNUNZLb/Vs2vCwXlwE0UHO/EJXNR4yXTZpUHX2N6+gSGa8GcEKo
	66VQeKCtPEweo7sRDDfPyK/yG8/E5d2eS27lBztaCMbnCM2fMrx+e1ex2kF0c3Hu
	Pb6whSVKVo6LH0tBcbQa7VsdB7mBlCfSM5fAcd06E6cxNU1wV3kd4NWMQs19QTeK
	rtO1jA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st890u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 08:42:21 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33bf1d17dfeso190861eec.2
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 00:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798015341; x=1798620141; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXrsk4o22IT8wm0aHonqign+Z84RKCN/d9jG6djQYsM=;
        b=ITp7J0pQSweSyIo3CDnOkI1lCYutndqHwr0MpZG/ziK4PCE5nKgDJS5UjM5LMjGaPw
         Madj+odRrGgoMRXo00HVqVk+/pY6yitVpjRPhgVuwITk6sV0dfyQaMFe58OyXVWLP+Bh
         1+72jL/ISMQx1uY3osRvd077UQn1tC3D7xd4a4JL2n6pKRJOq/zi1d3M4mv44W0h+knV
         7hAx1sXT9mPrRLDsD2tRMKnLIKaLatdDhlhJpSSNAEM5r3IsOtcVXHLYuISrJU68XuVX
         uzrkLZuKx1Qs4TXkau9pZv6ck7IKRreC1uBjgXlCe3klKlG9iT2BkpUGJUMWmRYnO/bm
         JHbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015341; x=1798620141;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXrsk4o22IT8wm0aHonqign+Z84RKCN/d9jG6djQYsM=;
        b=ZXTmzIaZirA5JHfkwx0DiAx1Z8MMBesExRYI3IAsDzrXta1KryoqgQpJTHvuCnIBAN
         ziEECJnPPZ685XbHRmuAzgSJeDaS/HtSpxWu2z27Hrxyx7s8T4YS3srhY1Kq7kDrMb2p
         JWTGXjNImNH/xSy5/sr7c04rZSjm0K2421B+zQ7BwQ8zS1tYVUbLjdg0s8GMV6fU9Myn
         MQdwM438R3jPnXaYzSZi9AHzScIVhVD4jf6T8peu8RnTwHIP1PJ6d5z68RLxrXLZjhIB
         5cyuGpcMR57vz3HiWtTXUvKbEtT9+ORPVCfP89GcMZjnFzB2ugUKAgLE+Shh3BYs3YxI
         TupA==
X-Forwarded-Encrypted: i=1; AL+hErEIDTpSEDhthW26OLXdbtChLcEkMcCrbPWMZNAOwUmJg08HNxVuw4Rh5Ig20mIXugV5dBm4vUfavg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF4XVTetPtU1gmqEh8C2Uyhpnr8N4VLpYRRW4WYmTi3lYd3ji9x
	LyYpXLr4sappkO7OOTr3a7hRHsXmPOKT2dMSIxN/vadY6lZax1RHxXq1sUU3zdjNMDMBbqNLGyi
	S7wDapkE1xCve6GogktXJITVPr3hurHlAM+kSW9VDTDG9+MTzvW4Hk0CyNQdTSw==
X-Gm-Gg: AZFdTZdkTHKe0025OLvfI1PezZwCzLZOlFj8hb0+XfM3PzkXBdaaGmCiEqzlZfqlUOo
	jip9C3n0DG5rO2KRjnlX0c7+PcBNJFhjN8JLWxLF0j0g3/HRJuSN5NmPjQ8VG74pX9zJJDIn6um
	pGStQlm+zyVYGv71LDzjlJPQUSx9QImFjQwuOpGC7KfPFjKl+jJF9yTgw2P3OL1Yb88DTEk266J
	I7K4JYeVZzr/lgTCHFXiP3b4bYzmSTbSiThILSSMDex/6HerGNbZh4fKH7QSgV0oc8IuJ0PKvC6
	LaNI/r66Eye09XbmdkBbMevYPn3barxX8IHnMaXrpJF7yYFrCj5VhNHWn5xf/YM9wi2vtZ/msn1
	ypObBTMJQUuTEks/PeBiWc+jKoYZbB0oAno1zz3MoiCjadL9ogRlOloCR7H9OakAduFQpSt8X6u
	Fz/v+11ZQ=
X-Received: by 2002:a05:7301:d196:b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-38b145b57bamr6944728eec.0.1798015340898;
        Wed, 23 Dec 2026 00:42:20 -0800 (PST)
X-Received: by 2002:a05:7301:d196:b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-38b145b57bamr6944689eec.0.1798015340328;
        Wed, 23 Dec 2026 00:42:20 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm15227221eec.15.2026.12.23.00.42.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:42:20 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 14:11:57 +0530
Subject: [PATCH v2 2/3] power: sequencing: pcie-m2: Add QCC2072 BT PCI
 device ID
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
Message-Id: <20261223-b4-qcc2072-aux-v2-2-477c63dbf9fc@oss.qualcomm.com>
References: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
In-Reply-To: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX26tDOgHYIlPB
 /yrGBgpZ+JyJhCTU51MC5Qq6Uxvs/JChpZ5fLVO/Ag/qSI2rBp5s9lFft2auIB+l/z1rrP3t/BL
 1XvgR/PjhUMCDwVjl59bDeQdmiy8Ols=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX9bH5thVQuL/u
 IrGFkxlKuuJEf/OF6VctRjh3+yYb5nKh6HjURmAah+m5UanR1mbQ/oTjQ6zPEnIYVnszW4qCjvY
 OLzbj93nVNZG3Zkol8ZDCHKrY87FBs/OCNY2stJpKMtBJIGbHxPgONXI0Yjay02v2WVBAiqafRp
 IEhyF19GfL+aCGPYnN4mvAGEs97xo2FZ6t7RSYp8uMdizkcFr2bUnVJ0bC+sdj4dyVsLnfgwDQ+
 RZj1+t4rX49VfJnIbpkH+mTjF1JbL3jyrMXCNmqYz49KcX/EkU08Y/F5/ViiNx0YyaOwd/kP9ZI
 /ZGsAq7qDzwU0OrilovHzq9MTccc42RU3Gstq81I5oW/ya5ln/DBg1kr7/qxkwieQWID6Aie10l
 reNgBVQ2WXdn/AteAsxlDEQCV827qJVLchj2KRZD0GjWmkxH5yOGH0lhYlvHhmKpFBmpSHOKZaR
 SQAtE7q7fOjI51jQ23w==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2b896d cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NI1D9o_0yyRGku4bACMA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: meXKaVjObNz57zO58loxd8-txXTePRtl
X-Proofpoint-GUID: meXKaVjObNz57zO58loxd8-txXTePRtl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230032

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
index 43eab3582d53..8f036eb492d2 100644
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

