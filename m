Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933061;
	b=48280pXdq2mb0mWnQiYgA3Mx3kiWq3vz7yP21Wtj/nn510N9GfrjHcvWkw46paABEJkx
	 lHl5pRQy0uvHno7BCs/VzhcpsBikf5eRSWjq3BsepSJAF4MGXvlr5OAqmpp8hgXrIsV9L
	 IyAeI5PxiQdO39vYJsR8fl5QS4LYzyd0aY5PHrve8FX6v+JlFtDUmsmivYnVStOhJiRYh
	 5jlJYbVnsUn8nYfwPHztVAMhN28HONpgMAnz5P23Y+94xzgrbzmgl98/ppKbMpQ4mmnui
	 oyfGbEarcrMqNVKXFuDBEj5j7xL2MoCbC0JFJW+STC7UuvSPnNBBkudn1RlDfjv7BLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933061;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uEvIyZeaG2ozLSUAkBhrmQtX4Tw/VTfhYGz3FJyHh3w=;
	b=Ys8gYt8pxJ2OL6rR1Pd1eaoeo5qE0/EW48+ZyBK7FF/llKv3GrW4kGsMwMs8ESGFDFuy
	 T5LDRqz0gR4P5+rhPp48XrkvpK06/VROgwQ/AkcuuKMTnOCtPZq4CdFdsYCA+5tsaNiT+
	 PRLhzQNQqEF2OxK1S4YrWc4kakPzPTK11dekv+fK2opicHli+W3TH6M1ur58xrY7nLC8I
	 pVS/hr1PXv3LJex9ioGIPr9dwe5e2cggRM8v881sOyyXJheXdUqTFC+7wJ8PUR9/UNZ48
	 406+O1vYLHFklCs0SCSCOWvgt3pbVY1U6r0gkcugzVH1nsHJYbvWDoqBHp443e0pcJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOb5ffQ9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ReY7QMMx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A95606A6A1
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 20:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9A95606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOb5ffQ9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ReY7QMMx
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEvf231930853
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 20:04:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uEvIyZeaG2ozLSUAkBhrmQtX4Tw/VTfhYGz3FJyHh3w=; b=YOb5ffQ9iur49UJV
	dFFd0MT4waU6773fl6QQRT5vpZfiCp45p7tx6csJHINu632zDA024HDfkKbPPj8g
	4eJaLJ028xJcxeIHaj9obzgniw5dM6CKY4KX/KSYLwbQjT577UonrUEwm3PC7mwF
	UnaO4WvSZOlLkKZSPc6evOECECmEkWZ+zAkaQ7hRaWncomR5K5+MnY4dgDCtFrMk
	JB3kW9nCbP1Rrl5d1qs9cLplfV0WbZfoYe+mcKo/+BMreFF3+cvVBMGVaJH6D/xx
	NWCK8h1loGie2lsi7qcwwfqfNvlbnK+sQG5fik0Gqo10Y1RT1obplrsAyLOtUSzv
	UXWPnA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfxa39rac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 20:04:12 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f02305c383so58567e0c.2
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 12:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796933052; x=1797537852; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uEvIyZeaG2ozLSUAkBhrmQtX4Tw/VTfhYGz3FJyHh3w=;
        b=ReY7QMMxd0I7CyPXVQ1cXyNX4NlcLMMBpoOvbq2gbOjSoVJEPXa5n/WSY+ys1mJMsA
         fwvrKPQoqKIiCkcN3CjTWLqkRw6i1ieDuKUrYjMTkBfTugnbySEOZKJUVrcUyuouB4zb
         AOMGdmLP9ob2DIQM27gtGLAtcpP9bcIemxkGvN3U+YVwRYBcWUv1642OYOYCvFnHiEHL
         JwcjPE9SMXHwBJr4ooNY2vMletJ1s6wBcncqsmFE60CKTc7wA8sgriWPYtVf7HVS2xt3
         8J6dcWnUxVSrk1o951yjD2+bLqDPPcEQw8wYkVbo/WQyJd5fu/0DTlQV9krI5iR5GYGz
         oi5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933052; x=1797537852;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uEvIyZeaG2ozLSUAkBhrmQtX4Tw/VTfhYGz3FJyHh3w=;
        b=sKA640bS0ryQnhJxTb1YNoY9XwYmm+Ywd6BbOZJVCUi6Zl8CVBbo5jy82ouctvLWSw
         tHCj0qUpyNMm24fkF16cUB+tiubvU8++fLMk0hkEoyhH7FYRXVHJKnMin3AuWkhgrDWX
         svmmm3xFg2gmV2oriDZBjglyBZeksnPtzRBjkK8JtJDasrHwXZbz/pbcrTGQkeOvd7uF
         t9DmbV0BS34nAPuRnxBNSYbo92b5mvTuBU8F/ZRbmq0PW4FT7/7C0yyVMbxV0wwu2TGt
         qsJeC4G56nXtM/kHxxmFHyu9v6czAH3z8a0HDFaBJHDedjVb7GL02qBTh/LHw6HV8nbK
         8ytA==
X-Forwarded-Encrypted: i=1; AL+hErFe+RjA67/3nau3bglDLhkLoHb/GTz2Gl+icnETD43B5KL/aSC9xkRHl2jYdKkZWu58WgKHLI9olQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0t5oX/Q44wsKT19uF//4sAcPLUQuL+Qv/x9mjWevXTYE0fDgp
	gd8VkVOChagjwlIWvCAR4K0f0XdPSJbV1B+KNSgioBQNTzfbIump/mifTJk+vyxm1H1/+LF6g8d
	YQeFxmmGyGekaCTink6W5AmFM2zHz7KsfdTNxA4/e18piADJbgJsIgKUPJWQ+ZQ==
X-Gm-Gg: AZFdTZcs4jzE32mVrQRaKpBNA34YXAFqRgrGX7xd+b0i/FVeLJZrUSbH1Tn2iQObAjF
	vKNM4gSyIxwz1NAZ1OupYBTURXAToS/jL0i2yZqqegWLpKJpY+8teTBGnfHkxPtnG3qSRFWlOjT
	vRDT4PVsZG0KBSuYhqOxrGeWaDlYu/l/DJJWZzG/NNo6MHyDb3FmJL08XWrhki4kSIxJs8PzDQ/
	wIMnOga8kqVRQAVpWnM1j8jzviqjell8QrmFvkQMMLDGYZNrrSQfY4/+1aYVVEjXuVaz5/0PEXH
	WfypGUGzHuWDlYbT0H+guvPJt4OgPJgjWNVUq+9AyVTB0O1oRGhVEwSrxguSOkSl5wvckwe3d9O
	DX74mjCY22HUbyAryhzQylsOlEeFcCAuBnazQNXWO2J4jJCpuQ8Zu+EDjdR+i9t/nmCSzaPXCE7
	VL3Ajc
X-Received: by 2002:a05:6122:1b8d:b0:5f0:4f22:b3d1 with SMTP id 71dfb90a1353d-5f067627e29mr513263e0c.14.1796933051777;
        Thu, 10 Dec 2026 12:04:11 -0800 (PST)
X-Received: by 2002:a05:6122:1b8d:b0:5f0:4f22:b3d1 with SMTP id 71dfb90a1353d-5f067627e29mr513216e0c.14.1796933051271;
        Thu, 10 Dec 2026 12:04:11 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b33eesm493947f8f.9.2026.12.10.12.04.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 12:04:10 -0800 (PST)
Message-ID: <1037dcaf-7882-4cb5-b657-74b78b60506e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 22:04:08 +0200
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 04/10] media: qcom: cam-icc: add the Titan camera NoC
 driver
To: Bryan O'Donoghue <bod@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-5-atanas.filipov@oss.qualcomm.com>
 <bf1acd88-83bf-4c33-aa81-d38ac66285b8@kernel.org>
 <VhaApUrTce8IjChhMNRVhH2euM4RlULBcJDzeapZYpBbqGBMbQ9DNe38EDmmJZsiPXlPv18KtXaF9lCjxCFMtQ==@protonmail.internalid>
 <e91858b1-0282-4165-8f51-b9e9e60ba1a8@oss.qualcomm.com>
 <9769e77a-2d00-424c-a131-b1295dc31f37@kernel.org>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <9769e77a-2d00-424c-a131-b1295dc31f37@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3OSBTYWx0ZWRfXw8rjUgV0AhTf
 bPUyyhPmDmx3sNcrt8CebRB6qkqcig8+f/UCv2ujVvXW38mubYRtgCjZmJX253OaIIQpKe5IzEK
 EFw0LMdKEgtINWKtnO6pK6P/pHts5PFsiAM6YfQuf8xBnFifLODzzdCz5XL/UqHzoXCKQE/HWtV
 Z5vqoeIeY4Dpu5+4mfbVFzoRynFP0wxn8xQcC0cjezB2QD9wpW7Ngc249AZikiWWLyJBxgeF5/m
 TXYFihKd7PwEUfPP5iMaP64W7HmmyVigPKVJn0s2+ZAJNMipQ1Hc+NLrdMlZ1RAaFVgkhoFQDbW
 To+OR96fF1/HQ5hTnzfOqYUtKFiYeYjcuk2Xtgq+1+pC8BvEN//dfU1nQGUBW2EP1s6j+2atjkC
 ZzFSKuZ8mjdDjhaVptdDZocbiK0ld2yl0qj0skh7t082pz3ZK0JzlUyaVRuo1kZkj5roxDjywcq
 /YCXpJgPXArxfmI41cQ==
X-Proofpoint-ORIG-GUID: 1FCTQBcK-0KwPVXZtpc9FoZMHntZ-BSc
X-Proofpoint-GUID: 1FCTQBcK-0KwPVXZtpc9FoZMHntZ-BSc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3OSBTYWx0ZWRfX2zhsvWxB8JD6
 tLRlyYThYrllJ0BmqqLUNI9zQZYQGQJsJ81kJ7kY9z3N62kqCMqOdDous/ROaidFST93Gk2+BFx
 eIgkzQqdcpDmYR5QlgzqA0UsFN9trlU=
X-Authority-Analysis: v=2.4 cv=XZUcX455 c=1 sm=1 tr=0 ts=6b1b05bc cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=gNg2H7namlsYTx3cWDQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100079

On 12/10/2026 4:08 PM, Bryan O'Donoghue wrote:
> On 10/12/2026 13:33, Atanas Filipov wrote:
>> On 12/4/2026 2:25 PM, Georgi Djakov wrote:
>>> Hi Atanas,
>>>
>>> On 12/4/26 9:53 AM, Atanas Filipov wrote:
>>>> Add an interconnect provider for the Titan camera NoC. CAMSS blocks
>>>> vote bandwidth on their camera NoC port to DDR and on the camera AHB
>>>> path. The driver sets the camera NoC AXI and AHB clock rates from the
>>>> aggregated votes, and the rail level through an OPP table.
>>>>
>>>> On every runtime resume the driver writes the static QoS settings and
>>>> enables the camera NoC error interrupt.
>>>>
>>>> Signed-off-by: Atanas Filipov<atanas.filipov@oss.qualcomm.com>
>>>> ---
>>>>    drivers/media/platform/qcom/Kconfig           |   1 +
>>>>    drivers/media/platform/qcom/Makefile          |   1 +
>>>>    drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
>>>>    drivers/media/platform/qcom/cam-icc/Makefile  |   4 +
>>>>    .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 670 +++++++++++++ 
>>>> +++++
>>>>    .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 127 ++++
>>>>    include/media/qcom-cam-icc.h                  |  26 +
>>>>    7 files changed, 843 insertions(+)
>>>>    create mode 100644 drivers/media/platform/qcom/cam-icc/Kconfig
>>>>    create mode 100644 drivers/media/platform/qcom/cam-icc/Makefile
>>>>    create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-
>>>> core.c
>>>>    create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-
>>>> core.h
>>>>    create mode 100644 include/media/qcom-cam-icc.h
>>>>
>>> This is an interconnect provider with bindings under bindings/
>>> interconnect/, but
>>> you put it in drivers/media/platform/qcom/, why? Maybe you should move
>>> it to
>>> drivers/interconnect/qcom/
>>>
>> Agreed. v3 will move the driver to drivers/interconnect/qcom/, with one
>> data file per SoC.
> 
> BTW what's the test metric for this driver ? I'll be testing it so I'm 
> wondering what you're proposing a pass/fail criteria for it.
> 
> ---
> bod

Hi Bryan,

With this series only, there is no camera client that votes. The driver
can be tested with the ICC debugfs test client
(drivers/interconnect/debugfs-client.c, build it with
INTERCONNECT_ALLOW_WRITE_DEBUGFS defined). The camnoc node must be
enabled in the board DTS.

Pass criteria:
- The driver probes and the camnoc nodes are listed in
   /sys/kernel/debug/interconnect/interconnect_summary.
- A vote from camnoc_jpeg_wr to camnoc_sf sets the camnoc_axi clock
   to the matching OPP rate (clk_summary). A higher vote gives a higher
   rate, and a zero vote brings it back to the lowest rate.
- No camnoc error messages in dmesg.

Example:
   cd /sys/kernel/debug/interconnect/test_client
   echo camnoc_jpeg_wr > src_node
   echo camnoc_sf > dst_node
   echo 1 > get
   echo 1000000 > avg_bw
   echo 1000000 > peak_bw
   echo 1 > commit

A more solid test needs changes in the CAMSS and JPEG drivers, so that
they vote on the camnoc paths. These changes are not part of this
series.

Thanks,
Atanas
