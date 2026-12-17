Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492526;
	b=nxpyW8woMl0BkVHmNk/3vpdwmnAq6jYeLDuVz93BWd1k4MXsHmKODAQDnShvPnI8y5Zc
	 L+W9tld9x8uGhb5SaSk0VZy/gSVNeg99HMu4JZS0UXgrvpm7oMnxOVXYZDHLYxYkSDdli
	 AyAGAbYGgeAEuIwhz+0WWPJsKsuOjwAJ+6kpCbBsUp74EcpY235wvPQm1671hNu2DX67Y
	 VJQTb+w9J0OXSIcXpGjoB3l0s5xtHDSBdJOE99iQxgyzsPTMU0aCr3f6e02VXdX8GnCs6
	 p5y67WiM3K++rGz2d1mC779ISuHWjBYXOADrHOCluensiCqbupMcS7PYd5a/oTOQO6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492526;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:From:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=qN5We9p25TyekDlN3Jmr0SF2Jn5NPISYPcOKN5WAQuOzf6kF2C4/vNR6fwcy671QIdWX
	 UNaGITMt2YtRHUPaWVZhGqby+5bTGMhvwRDBbh7ctHUP3fmkHxra4oA36ABXTmmWKIwKy
	 vA5wR/EeXJ2o8jdXNsQxejD6yasVJP7pb2laVG/ybs070X2CuxpiMw9X223F6PUJ2c7Sy
	 ubDRjnEt0V0Z1QFVDNIgrrmaNQ+g1M0b7nTmeKgFsrF6quNKJTQcvLH9/m824JWhtj7vz
	 UH993LWzJIx+q8AG+tmiLBIOsH/BOlHDRWp3948YlKIleYAsQ+GZdZUtCE6ek/ytkEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="aVMfaN/5";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AtAqwusA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D514E606A31D
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 07:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D514E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aVMfaN/5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AtAqwusA
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b2sE263929
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 07:28:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:to; s=qcppdkim1; bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5
	NMpJWZG3hSuFU=; b=aVMfaN/5iA8MP76PVd6VxOq+/J4INUotWsqwlFNl5xPKV9
	7SQY7MmS5FZz5sTOD6ZsXmXKJWucjCcT5EGwdydgjYLgs4KQKPPFXKn/QdsCyHbG
	y641kILKpvL6yBGcX10vQIGvzS1rVlzUKrUVCb9B3zMH7VMXHwraPkyZEUaLrGiE
	mmV5E8bJs5OLvnyQF4RfnNE9RE6DXgCXc0XRvhF/cry8S3B7g75k3yU3V8N/52PY
	dxrPQTD9XPBpxJjPsvu6JRgwK08k1nYQez+fUtqbtMpLOH8DfAWfJS5N65Gx7QPM
	3SiHKKahYiKti39k+hqSZ+/xfe7+nvZ+cP85Ri/A==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cuv8x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 07:28:45 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a486ff73aso1415339eec.0
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 23:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797492524; x=1798097324; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:from:to:content-language
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
        b=AtAqwusAg8SrB/jN7bOMcTJ7pBVxoqENlHLy180oszed+Eo2SeFCjmPPOLq7SN5wo4
         kaW5rQVkooyRn74V552CeEmUKZYaThUxLhbCTHAOriIAGpCFewpOp7Tdl6W5XpMWRgpt
         QRnMPU5u6IXfGA1TMdHbnmc8xj/7WL4ns1/uaxbkdtEYVwSozHDO56Tng1+/KZO+KrVH
         55cCn63UdgSBilR4Cx6PC30FzHKTBi8iIQQHkwgE++9E+2+svF/chERQ99xVDMDAiQbh
         /dsRlRLYg7eJb3/wfvykmxgEPkNSvsy/D9NJ+ttOxAYNdV3JHWWcRaDIfrL+27G6FFhX
         4OYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492524; x=1798097324;
        h=content-transfer-encoding:content-type:from:to:content-language
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
        b=rk6zltwL4Qovjeol8sN4cAhPbK+vTWfDebOZDmU/ADEaVmbwd1KvdMOqxJEoV0Ga2R
         vwaPAdRy+wNKlCKFFLSERLYjflAmoTROvJ0Y56QzQElH02EhVtlWks2/piVssGioRSp1
         tYL/Tv8dV+aiVun/Q/jZgiF6MxiBtq1fJgxmIp2nrhODFiHkTBVAO1HNS9EsGCrC1kw0
         ZcEJpXzsUkSy1myVtFapGIA4t+CfAw8OpANV0h/VQeSUeHvq5b++7W5WZfMPOnhQ0wde
         aMqQ4+sqylhQ92WjwBESjnHY1up/4bs+8usNXHFQ6CWYFzxtKzNtRg3y93PHALQiRWzq
         9E2w==
X-Gm-Message-State: AB4q+uGMSB2yK7IIRdFnz37o5rP3HAeBLsJ7zt4oCU5GmxEBTqaWY7KS
	nin3VEeDDGVB9OFLapbZGoGdP9b//R7q9rhAZqhlAWZv3u4XuiA+EPDMdUhBtIYzNqyKNrNikfm
	lvhfkEGCqvoZf5vjcPc+LkgqCMd7Er7C9Y90oKL5hwZk+9071VAdJF/aKxi28lXv7urIL
X-Gm-Gg: AZFdTZdrCuYMVgdUh2nNtYtHnyxJe3spvbb/M41GYv12RIJqazw63nuI080SV4JWRMW
	kZ8S5p/GjC4hKIM3q/4ToS/iQ+fRiTxMmE/rFjHAg6R/RrNckKKnUM6OdvAdeScwl40sXml8LN7
	ETuonmBasmazFpUjbtXG5IGaKiCX8u+SJwTGZ65gC0potELW7A14HEllWKC9synIpClIBBq76dn
	gcFqpblMboJXNm7WgfSYrIxpdEgZ7k18vuw6oi1LKUJuLGaU2nyyz+bxvV7D+lWcoBIv0DQxWW5
	NHN5EQFneTdSyjuXZKeyb6r8VtZIBIqsKvuzIuVdiCKvcQ46kXMFOn5Rb93hSOS5iIqwStKyPBc
	ZkFZZaaz8O1dD6zOfB36pCNuv6ArefaGNpyXrZR9bDTAHsGGXFyRqy2ti7krjWgTsxOzbEZ/c9X
	epLw9xxWOGxRc3g+M=
X-Received: by 2002:a05:693c:2d94:b0:369:21a:dcca with SMTP id 5a478bee46e88-38a7259e598mr1299800eec.10.1797492524340;
        Wed, 16 Dec 2026 23:28:44 -0800 (PST)
X-Received: by 2002:a05:693c:2d94:b0:369:21a:dcca with SMTP id 5a478bee46e88-38a7259e598mr1299765eec.10.1797492523703;
        Wed, 16 Dec 2026 23:28:43 -0800 (PST)
Received: from [10.218.24.172] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm17764538eec.7.2026.12.16.23.28.42
        for <linux-pm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:28:43 -0800 (PST)
Message-ID: <d586d721-e815-438e-8c79-8b159100985e@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:58:40 +0530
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
Content-Language: en-US
To: linux-pm@vger.kernel.org
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b238f2d cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=s5jvgZ67dGcA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=tclcd6dtLQvEqt9_mmAA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX0hB4gwQhIP5W
 YXqvPNng2FiPTprB/LSTqkL4+VtYyZA8SNLXFqj/fwXIyR0AJteZfPKU2k7OZV+Xxv0Qn2Hv6Xl
 o50t3zsH3LF2S+LxGXmXCz5Ndzvg/lE=
X-Proofpoint-ORIG-GUID: Q5q2B5uuXnRru9yUsWc4AMmmAVRIGOHf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX3bsHlYXACVNB
 tdZsdPJc6o6mz6Enr+z0RTL8Ezra/Kv6yPWsgMgVUIswovODyYrMNUlC+uHSzSCEPhXuLBjte/5
 URe6adma4Gg9QwtoZeEdYLr3SIkJTCPhcXBH1edxUEs4x7ldJFGYitPIO9KopGYN/HIAhKjhhgb
 YgeUe6hW3DMbVwlbxzzMjYcRY6AOlvgD2gHNTAzQ50I96Y0zi3W1sCqTYSdgOj70Hd6Y5JTQY2U
 EsnjvpcVMntv9wO4WsazKE26ZeBu+/ehvm5EOXDRZr0bz9W9Wby56HAT3WeQUcSFAJG1D+bWzl/
 xHPcrpbN3IK5ZypbqofKBWvueJP7XTSKuwJvyDlxpalo/TNdHqSD0n4I/gEIJJnVJdJca7GIZRY
 BuvgTvDBOa2wml8Hg13EN/872p9xWRa92sL5lDuCTLMzVCdHGNTfBkM9/W9zor9RtHZRhPY+8qE
 YxhAyDc4kLCXW0JL7Dw==
X-Proofpoint-GUID: Q5q2B5uuXnRru9yUsWc4AMmmAVRIGOHf
X-Proofpoint-Virus-Version: 
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170029

