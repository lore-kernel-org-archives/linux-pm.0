Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798489923;
	b=gR52wZ8N1zkuI82Vqwc5DojKWPajQKotF6OKjw6lUV+XnXi+smA9nYxOqRH49G0fOnES
	 pWV+igHq6v9FUitFVHF39OdSpxWmynBJUcLFAP9XJ8pNI5OH1i3bFHPiloilDiTiF2Ef7
	 +TH6dQT0zY8cIxehkC0FcEGA8nu4K4/Rh6tlXD3J3vTgTs3jUw4zu9qPQKaDQN0M3vXex
	 Pc+PmOzFlB1DAZhirOtTaOpUvS/bNuFr0TZQVS4vaimqiy2RLvNhZ1E3MEBxeKy46IG44
	 KQZed+a7dv0LR1O4CvtNC+5CF1P27+IcIqA5pH0bHkOk9E2ZTZhnuJult+bupkf2JiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798489923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=p8e1lZ2FA3l+2QoPVV14F26OqLTpNfoAZrSZ+7AFkDQ=;
	b=SxwELwNM+Np7iEPXKU0RFuldRbC5hGx8d2ehE8YgMauSwglkUgwFLSB38k9n9jm6fQps
	 Ln6gwaTbeDm/29S/uCg2OWT88IpCQLmZfr9RlUxYygeDrRb0SQiSBnoCAmehJto4lFj5Q
	 d0Xfab5zDtM91SoVHwz65nH4GiBgeGWKBLnI6d1OqpoBNuwi8/QUJXK9A1T/GInfkzMjM
	 gx8VNcc080pr2m6JVpNTPMBRuYWVg2g1KMLH2kpVmC+Rlv5QmrgKq4I0nX6/gsKTUY2f2
	 POWsdaZSbnOlhhy8N+lF1ecrbYLysygUvJ83i4JqmBmem52Oau8IHDz8hvsFJs+918Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LJtH7OaM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QkJcz0QZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A998C606A684
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 20:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A998C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LJtH7OaM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QkJcz0QZ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSJpWo14193840
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 20:32:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p8e1lZ2FA3l+2QoPVV14F26OqLTpNfoAZrSZ+7AFkDQ=; b=LJtH7OaMHSVcvwWK
	sN9Dyj5lc00c9sLgGcR4tC0mQfT2D/ewaN1ymanijUiOcK6BRkYicMCNQgQzy3H3
	gIrYnu06PSOiRDUA2jaYFlRqTTWsFyt/Z438ovjLBKye35H2ztUK/bvv073/vXRL
	REGzSjLVm+Rd8Fz/JFoC1WR4DIr1HWMcRFGYiFB/E+FA0mOnlV5q9JbWoFTS5J7C
	PoGL9l98+4e1GbX17r+NQuEeZ9Ro81XEl+imWe14FTV1rpak4aw4KBaLqQAw61mw
	Jtx+ALqskIWc2iYAOxLx33ajNHrIR9adgWWlNgdh80pEsTSYMua7Quzlxo/rrHPJ
	elGBPg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuyd0g8w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 20:32:01 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9547fb7cacbso1132523785a.0
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 12:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798489921; x=1799094721; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p8e1lZ2FA3l+2QoPVV14F26OqLTpNfoAZrSZ+7AFkDQ=;
        b=QkJcz0QZ91Bpe/+FvgGeLDpO0xCgn6IVBDk2YJZYXPnYOF+5nL5vWP9dclFfrZ39+2
         SRpIlR/xecwtNrS3/yQb3tsfXZ9u5p7BeFzs7DM0CKooBx7aMouT1Ew3wOWhN243rh4D
         8/iFsK1CdGR96UOT2BNLzG7PMtMtdwCHtrtd1a9gti13ZjSKV+7GqND8YfRYsqh1hN3U
         4DITv0xiXBH/NBKxbqVY326+lesOnsZLg9sBRNMwq5NPRgFV8cL0m9/eoWkQvSOraqWC
         9T+kF4IdQo8piQ5xG8RV2E/Nm4Jo71tRnu6BGj0HGbXeiUEp+c+m/xX6w1nhIGIoOHPL
         uHdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798489921; x=1799094721;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p8e1lZ2FA3l+2QoPVV14F26OqLTpNfoAZrSZ+7AFkDQ=;
        b=fXMymPdZ68KuP20F66PrR9TCK6/Uvd5cv8cuTW8f8rluo9N2HWsctFPq5X9xaTM9cL
         LRxiaas0P4XHEcuOSz/+1kYagKtBm9JgjhHRtVTUyqgtUOyvy/kIPUWyGlUltGVIrF0R
         H8504WtctVjCZ9VByL2cCxCaRasZ2O3+SXC9mKpq7dEMdShLFGPWJNxMkKdkveQC9BU+
         VElMA+xpq+izJ5+giNF/oAMxJm0Q3YZceWeNLQfhkQIXY/1Kkh8DpB5Rk8ifMiAUsrjs
         RWq9i9iZeYZw85kWU7mDPicKVVexjODxKh7SmKaMSIsR8uC4zmQOE4AcjBKRkq6gpVau
         /nJA==
X-Forwarded-Encrypted: i=1; AL+hErHgPreN/VvUU7pqpKZqr9mjp2Zme0ocYlJT6VEmnHoaRcf389dgmfTUp+BsPlnbwgCGs6dJDcAPDA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFpqruAntxoqhn96THgtgIPYHXXtpq6ls0GKxhGSXv2yvEXRuLe
	FIyUKPgbtxJVb8/AX4rp8nbttIJF/gPTOCLusy9aoPjZd8yQB7NDnhigdyWX3ooL2+DZhIFzMH9
	jq/P2Q9tZK4LHcX/OZGbSaT92Z8qaRRRQ+4ETOjwHAN4XHXHqTm4f2LuSy/kOUw==
X-Gm-Gg: AZFdTZdwaUchXG34D2ZxrHyS4yOAypPfxIcNkXQAtF7kQYvR7s3uIOOxMY0ZiB1V6m6
	l+g4BQc+FdiDf6Ha7AKjUvRYaNmUPw8Qe8duqPUm4ZkHWa4i1EAy+DoDMKr05sc0YFED3JGdx/b
	B3xqi0KhXCddWOUvoZ4FkerawNKi/dqZrtDJKc4ZE017XyW1zruLhbRDg5vVV28KA5tyToXqhn0
	758F8bt4YyOwIvqOhWe9TPbIIxNJ5yBoUHGwLcZtNmzx9NirD1EZoOBvNS0kzLpEBtJBVJRDd1n
	QH7DEArWYhcaWLokFfjKpyROhouR+au1aHjIlGm8YGn7NQs6qvqwmxaZBnSf4J+HOKDLC04zFz5
	HIII803uj2v0JrS25ItGM6T+zcLHRQG+fU9GkxYy2voyFPxv6UMRjs585e9qLIE0qfQ91La2ZMi
	DEOObKL7jOjxVE2NpXBd2O/cJB5uG/h6oKHO5RLWstFTr3qIL7WtiitoxWA5XRONUzeOnHpG8SG
	jWtYY0=
X-Received: by 2002:a05:620a:7114:b0:957:249d:5ea7 with SMTP id af79cd13be357-957249d5fefmr3472652585a.42.1798489920798;
        Mon, 28 Dec 2026 12:32:00 -0800 (PST)
X-Received: by 2002:a05:620a:7114:b0:957:249d:5ea7 with SMTP id af79cd13be357-957249d5fefmr3472647185a.42.1798489920246;
        Mon, 28 Dec 2026 12:32:00 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm64748637f8f.56.2026.12.28.12.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:31:59 -0800 (PST)
Date: Mon, 28 Dec 2026 21:31:57 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Wei Deng <wei.deng@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        quic_chezhou@quicinc.com, cheng.jiang@oss.qualcomm.com,
        shuai.zhang@oss.qualcomm.com, jinwang.li@oss.qualcomm.com,
        xiuzhuo.shang@oss.qualcomm.com, mengshi.wu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
        Vivek Sahu <vivek.sahu@oss.qualcomm.com>
Subject: Re: [PATCH v2 2/3] power: sequencing: pcie-m2: Add QCC2072 BT PCI
 device ID
Message-ID: <azLHPUTReJ4E0tVj@tern>
References: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
 <20261223-b4-qcc2072-aux-v2-2-477c63dbf9fc@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261223-b4-qcc2072-aux-v2-2-477c63dbf9fc@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 4u8kWql7cOj85IyJ5qROMQEZyzulUE_W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA4MCBTYWx0ZWRfX9rEHbMDWXa50
 l0M3J5rHCOZAFnqDVs8nPeeu2iyKSbdqTo7T9KerCKnFIPRwfNh/8+kOFONPspofMBmrr5h2EuZ
 DTlRD0cSjErSMzf/zix0mArcG0p+oYk=
X-Proofpoint-GUID: 4u8kWql7cOj85IyJ5qROMQEZyzulUE_W
X-Authority-Analysis: v=2.4 cv=Ue7E26SN c=1 sm=1 tr=0 ts=6b32c741 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=oUbFLKuASIDPmWaIcZQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA4MCBTYWx0ZWRfX69p+3EGJ4lE4
 r8q5miYFqEXomPpPc8DlQkzAhMDKio6NvfAPmTImKGgd0ouyGJZqTcJCuCZ4NvKYOFkGXeJO/E5
 HPCwBxnPGNm26YfLSvBJW3eJX6RKMQUwX0bDcVLWwERaDZ3VFK98HmDcj3/JEyzlqhRAD2z/QJH
 srm1pFW9NzXx3mXSrZDBy3cUzHAWXlElqPNZqyxccvxH04QaPeS0JhQJb2w/EGdE7JoIfOI/Hye
 RsnM7EfuaFuHUeWluEfNj2yOprmmIpTaKAa1LlVPnyCX+Padp3q0Y6KyQYXZ/6QFfw2F9HNu1i8
 IC5TtBZWwjljW23WIen1oCTN1cI3OV2ellb0VmJ7ivonEn5HpeYx56JWDTpb5QFjkNDoLyHewwP
 OUjEEVzamv+RaX5y69ZQZ0JPAJO+bOVzPTgUJRvNdEDGcQGs4cDGVJldGNp5LOnaPbMrtb5A8P9
 R63QsbmsuPmLBxLM6wg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280080

Hi

On Wed, Dec 23, 2026 at 02:11:57PM +0530, Wei Deng wrote:
> +	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1112),
> +	  .driver_data = (kernel_ulong_t)"qcc2072-bt" },

Could this match on the subsystem ID, like the other Qualcomm entries?

QCC2072 also exists with Bluetooth over USB (0cf3:ea00 in btusb). With
the bare device ID, such a card in a slot with the UART wired up would
get a serdev and a qcc2072-bt auxiliary device too. That is what
a39ac4651e3b ("power: sequencing: pcie-m2: Match WCN6855 and WCN7851
UART BT variants by subdevice ID") fixed for WCN6855 and WCN7851.
Sashiko raised the same point on this patch.

One ID I can confirm as UART is Foxconn 105b:e14f, from an ASUS Zenbook
A14 (UX3407NA):

        { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1112, PCI_VENDOR_ID_FOXCONN, 0xe14f),
          .driver_data = (kernel_ulong_t)"qcc2072-bt" },

Bluetooth setup over UART completes there with the earlier serdev-based
patches. I have not tested this series yet, and I don't have a USB card
to test the other case.

Which subsystem ID does your lemans-evk card have? And do you know which
other QCC2072 subsystem IDs are UART variants? The ASUS Ascent QN10 also
describes a UART on its M.2 Key E slot, but I don't know which card it
ships with.

Best
- Loïc
