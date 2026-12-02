Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192069;
	b=H3aMpin96erTYlSPUtX67u0DyfifdtrG327OKahSzWUekVX1+FY7ExxpVUGrWnM86thv
	 zAcWihDynJUPyGRV2rhxQHn67XrG6udJpYj7h+YP2yfPMUXmDskju4fT8BNAlLj61abU2
	 QksxXn87QJDPUH5BwdVUGl7dEvgiAfTlvvXFuPGRpxD/79NgskKnMfq12qf/4w6a79Bhl
	 jLC8dQCEjBzF0YhqsJsNjcDKhav+44oPjutEKdKz1eejNzXHeUqKlWZx2aHDlddOLQlb7
	 diQTVZHa2DUddtv6lC5ub8jr1K7Px9gogZp1iDboOc2STjq15pXJ8Iw2WnYQjD6VBIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=c+1yvymF0OvijY0TxbExfzc+xTAXbvt1olBma/zSutA=;
	b=BIH6uH8WHRbs57bDnETxm7O9ZVLP1xXgmeViIabxwvidaHVTpX1vqSs2+28mVZSF6MwV
	 DyoDOQPG8uwTPVQonk5a+jd/JE2ex9v1C0IZowjT3tJpU/tL1umD4fMG9UL27dbQ9E/Mx
	 /eaOMbPqT+vMhmzzS2dLJGKKZg1Tj5Bo7bqJA/AjcPq+CJi6YZbru4LXIhZH5u3s5LX1x
	 KhhTX6TTDt0P8XuGXZ3RfC35/AgKhMy30k4fuL44Af52zo972VW+PL4zV1F1MMP442GLG
	 He8Ooqj9BrKDlQT0amGSTDzdC2ioaw3tbtIWi1ou3IExUmzgEXlgkz52MK/0rw5E0qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GFBiCl58;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9I4G7Db;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B663F606A335
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 06:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B663F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GFBiCl58;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9I4G7Db
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u8fC3933032
	for <linux-pm@vger.kernel.org>; Wed, 2 Dec 2026 06:14:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c+1yvymF0OvijY0TxbExfzc+xTAXbvt1olBma/zSutA=; b=GFBiCl58PgLgihQn
	7msRuGfRNV1E6qFtRabPqhUl6M6DYIJpmls3cfsUoaARRMDkfclldtOuHXaX1riL
	eSx6FKXpB1kdVVuSfudAUNEyhPBKPnSoiWaniT+r0RSzcpnAf2BVhZ4FUVluVvDS
	S9+KLW7PqgjCRfax6jjyvUndJGzH1cNxrV+256U5tTetD6Hyjrrn3By01+Lb61Qp
	nXEOEJ3xY1GcFfHjSXMCd80rswHgYEmxT0pSF9qXR6ToYBp2JrX1Opd/RMsJXV08
	wIvqe2EozMUO0fETGGuWW/A4R+6bzTSQasIFqZ/JZOhchscvFWB2lGsVkHeNpW20
	8QceqA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax2e9c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 06:14:27 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b266fe1029so1023316c88.2
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 22:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796192067; x=1796796867; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+1yvymF0OvijY0TxbExfzc+xTAXbvt1olBma/zSutA=;
        b=O9I4G7Db9z+y/r1iKcgE3UJWYb+cmwl/njvb2JnSUiETV1hQ9lNZtCc4QrOy4u1pAZ
         9sDC/ulE1EMW7FjKSy9TQt6tnKYcl3AIup2d5dlUYkkeHxk8+i2LHeYX/fu9i93N8m99
         /eekXmMo+/h58g4ciE/h5Ym2MOGItssIv2+X5ylm30cSt5O8FmtWCU6dCF1oA8KTNEHE
         ZFoZ6njaOw0zadyConZ57a1or2RockzqbaRAwsygIHfzLg5Y6GzP3nypNV50KdkaJarq
         cRuEZOyuS3ROuh5yrBX0NePW7hv70kh6JLPGJ1V9mPceIkMFPm2gMIPMBoBuYS1nzo7p
         x6Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192067; x=1796796867;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c+1yvymF0OvijY0TxbExfzc+xTAXbvt1olBma/zSutA=;
        b=qDV9J3KuKvIg6xiFJfDufbu7dkNmqM8zJhUpXA0uGy7zN9g7m8Gbav5y0c8+P29pCg
         fPPJ3FVvDGFSWmf+Q9Rm33Geu2u3CqQexibuwW1XCDORUUZZnsLl4mTabSNrx/5S+rhK
         IrJQ1owgfUANePi0rHMkwv+Qr8Rbj34SsYKQBnEnQImJ2Vz0iH5fkStrWR1b0lje+REa
         pf/ZUVSWVa7YztkQuDKAc6cA6rvrLD81OdqabpRItRGHQ+BIZy+auy2KaFSMOG/153sw
         hhbSRCPWFDJwuCRjbT2T+FrW17qnILnZ27FQuOxO87/SMDDGtG6rvaSisOfONlk2OCVE
         gVZA==
X-Forwarded-Encrypted: i=1; AL+hErHelUBA6t7Wt0WT6MhpV+xC7Q2L5DiZVV6TaCFLwiIHIB/sWl1pLphFFIWBIyboFjYxIerl9U2Ffg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8gsPPVhGMUkWkq2BqZHmCPVX3GZ536dJrTDhtS/Fy64Ra9npdR
	DMMT5D0/sM/DqE9DmrXho8Kp6Apcmx9+SvLiMLtq78A9CH2lXFsBAxAEgi0rq9GEE5oY7EoOTzX
	EEeXthGrQnjLffM3cpKfVO/khhO9J49lxBq3eYPdlm2e4LtQ5hgrTpR99TKKYcA==
X-Gm-Gg: AZFdTZfFIHhQ51jWaimxUQl0I/QL7SdinbTkWdxCwGvt/AX+Qy1tm5lTfOnWjreWfbl
	Q3AGxMxtMn1+rEBx9ubzJwmVyd9WSbJSrqtmfpZvDBc04eN+NA4jph4KNcA4Y/WRWppRl7JCqHT
	MYVhjfdgvNRKRZj2xeq+mn/tgpO5YYmEIH6JvrWIzgj1hU3OJuyvTvR5kjf1Eu3I2IG+v5s1mHR
	75fpIS/ppfpO6Svh6oEFyli9ZLuTFU3h/3ELdaYjtT39mmg64tV6uhSkXx/ELW7+mvAsdBogbVe
	6NuqzstWolU8qqabIUEwCFnyTDMxdlLM+s1XToaQieyxelEFMgrhfPmUznjG9GBs+DJ2DoqfP0O
	Fw/zpy/X+WYOjttOybCcf/O6nFfC0n1Q0on2ck0AZ58feamYlNxkBjgJGoGqIzPhyXxdnY01j
X-Received: by 2002:a05:693c:20cf:20b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-3872e1b7fb2mr3294347eec.2.1796192067158;
        Tue, 01 Dec 2026 22:14:27 -0800 (PST)
X-Received: by 2002:a05:693c:20cf:20b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-3872e1b7fb2mr3294311eec.2.1796192066623;
        Tue, 01 Dec 2026 22:14:26 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm127308756eec.26.2026.12.01.22.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:14:26 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 11:44:05 +0530
Subject: [PATCH 3/3] Bluetooth: hci_qca: Add QCC2072 to the PCIe M.2
 auxiliary driver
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
Message-Id: <20261202-b4-qcc2072-aux-v1-3-9e43386e5417@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX+/+GomLwYHwU
 S+6vG69+5VQRp6tCXxaJwjRxbizf6mYfEuJJw2TtMpn4XEmcsvi5Cp6t9zoQqIXoPK1/shwUmX3
 7I7DB7emQXnEmduW0TcCPfkCLAc0kiA=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0fb743 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=URzXOxsbkQoo8dNX-AYA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: gxcAthbAd6q4k2Mg23LZ1vbhixCLEZAW
X-Proofpoint-ORIG-GUID: gxcAthbAd6q4k2Mg23LZ1vbhixCLEZAW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX2g4V140SNP0S
 90duZ9x0SqinKaiOJ/bZxMFnM7YExc3CgKbwbn7hvHLoifygoFxcTgov2abdRAwp2XkO4M3JwlD
 IaRiBLKcQXPCUq4h98qum9vcnFvOeTrI/O2toU7m/uz4PMv3TnAV7mDycy+J2W7YBBIHNMuWEmp
 NLASlmYoBovh3e11jVTcmRsgEk1V8B79uQXz05d5Ayhnz4wx1tgypfKdtEkrJQClx7MCK81204D
 UqOdlL0r31Btlg4KNfBUNXj1tRMwIHYbXKh1xJiYKQCDzjqSGxnu59WSHpFVHY0rp9iSmw+QaFO
 uWq6XVk7txR3eBabcFfeuki1HDz8XgHzxMkqTr+20XWwivZXCipdEym0baqLk1DhxJNr9TT7/UJ
 E6z4Ksz2oeZ7fJ98gB8j6aW+R6zsR2isDeG1CJalbv4tKHNN7OFgoIckV4Lus0DY1RcrxHeUMhy
 PgefpB39Se2fOBEZvHw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

Add the QCC2072 Bluetooth device exposed by the pwrseq-pcie-m2 driver as
"qcc2072-bt" to the auxiliary device ID table, so that the auxiliary
driver binds to it with the existing QCC2072 device data.

Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
 drivers/bluetooth/hci_qca.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index a39015290890..6e64a1b86e84 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -2964,6 +2964,10 @@ static const struct auxiliary_device_id qca_bt_aux_id_table[] = {
 		.name = "pwrseq_pcie_m2.qca2066-bt",
 		.driver_data = (kernel_ulong_t)&qca_soc_data_qca2066,
 	},
+	{
+		.name = "pwrseq_pcie_m2.qcc2072-bt",
+		.driver_data = (kernel_ulong_t)&qca_soc_data_qcc2072,
+	},
 	{
 		.name = "pwrseq_pcie_m2.wcn6855-bt",
 		.driver_data = (kernel_ulong_t)&qca_soc_data_wcn6855,

-- 
2.34.1

