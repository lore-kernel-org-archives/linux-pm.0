Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000279;
	b=zcK2Wsp0O6ePNG+7mi8kIj0S9j4xSOmRbfOGojki3ysGQ+RKf0+2YXwaQyTt89IGuoKO
	 diBCgXagFGT1wt0WnmKgAdhpqXZxWCQWoq1sQ7nRiT30CmvXTeFPyo+ztegvAN5I28mTC
	 hVxt1jBA9+sjOZIru8CsJvcxJCyrz0e6Q/F/nmjQBUbO6uj2v9mAvn8iY6C6pvJMMXcjB
	 hbali4AqnC4x++XyhTUh6NMSj9VFrmLXhT/m2vLmu3ejF6W7sqqzd8yBRyvYUhnpzmqA/
	 uwHBByGX75lhskthDgkws8bHLeX93FG1TFMiRXPjMG7MvwFhRVBcN8mW2UeeQ+ol6fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ge0pmxBYTSgNAiOk4K3nbWlHkkiK+d5QKkedBiPaBt8=;
	b=CkeRkxUb/4i7aDSwOTGMftIQlZySC8zcsfFsGp+sM6Cw1Th25nqPx3950SGV5Fdb7Sw7
	 hkcisZXvvD40cfGGRgD9bGZnOCBndb8I//p0wJ45kLJBl8Dh+ISMntDrRrU5SW7AF6iLV
	 lDNkq7WugVjMB0aOroFbzD+AFrIiq+Qz4aTDApC8Srvt9V6MEoSRhthw9N5eiMci9qXp3
	 i+2fAuFClQ6DKe4tLPPYVUnav7V7YeoJ35m1d55TcOpULXzMSxdXUotkmESB3nIXTIVBA
	 +jdlJpwRtYkCqbw0KRPHdA2lmg7Gfcrxex4+B1BkX9sifRMSKgNU0xhv6kOwVxQjMmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LPfSBEzw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UGjwVSzp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B14606A329
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B14606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LPfSBEzw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UGjwVSzp
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8po7W904627
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:44:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ge0pmxBYTSgNAiOk4K3nbWlHkkiK+d5QKkedBiPaBt8=; b=LPfSBEzwypEAVY9a
	N8M7J1g0FDaxEmn0YpUoItSxkjaVCSKcWyg6JZLDumqCr4+ShmUZ8+YKTgmMThzq
	Ea2Vk2Egg+ShH470Ex37LeKtrjXvrr0l7OIZdYYnGDOLT0huVu3jhYD35+7bb6G9
	H+eJ9cBqvK08UkRerwYMgJk8O4NCjqj3l9cadesmGdV+4/48WNubKOcEK7Awa97P
	uTtzu6XJw0+Kks5NpPq2DtLJAnYGUFq8LWiTnhbtpskL343VCP9Coksyf7Bh02jb
	itiZbSJrUFl4IC9dwOEUXb+kSYOey5hLSP3fzWLYU39iG1zgQooQz4rst7AQ+NwM
	PZ4NMA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpau3h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:44:38 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e7c8ba388so2982071cf.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:44:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797000277; x=1797605077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ge0pmxBYTSgNAiOk4K3nbWlHkkiK+d5QKkedBiPaBt8=;
        b=UGjwVSzpH7x3nXbQvknuqm70F2vU8F7VlHNI2aAJqmriiRfjM1RR5neuVMucM9tVZe
         0OxfW5SGSb2Eh1y4jtPqOnaW2rAI0v1SncoSi0EETMGLctRnsf4mTIMdDIBi26Y0hfCv
         6GOH0L6Z8in76Vjirgidyr0E+NOE1WtABzyAq2roBX2tq+vg0DQWUjn2RnMgPR69JroG
         XN6XN1jNZNl0n8E5Uc0rc1qKmRnh0bL4uEM0kQ8611s7WDtejgHSPXSGx5/p7TscAccv
         /tF1SFanxtjO61ngB5V8XMfsiURDnqb+sfD00w/c/uksAKXcQhJs/jXPrvVwTrAQT1LL
         PeRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000277; x=1797605077;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ge0pmxBYTSgNAiOk4K3nbWlHkkiK+d5QKkedBiPaBt8=;
        b=ZhGI3Fwf0Nb2M+Wpca/RHb0+f7BeplUYuK8LF1nvGtp4gosdB/KZLpwJFHdvZSuEzY
         kiwyzA/rIOyCzrGP1Ys78N5w74tKnMFeaPbwDhvIUjaMbO14DJ1MgpQgCy9Xz72sjxXO
         0orORv/ZWqpi8HdvWo7o0tM7CSiFQOmppD1nRwtf5OWC42lG5DsqsbEnXTJLfjjFD01U
         CYHMEqe+Y0oNMf7meDMyr9xnSNohVwKguRB8PnsXA/zP/mfZcUgiEm7Nc43bVaMK8SFc
         IR9FTalvbSgcLC23zP2pdWdFC2HQu58pXo1nM0FB3bmksTWSmsRRxa3v1Ob+cfNJawYU
         czZA==
X-Forwarded-Encrypted: i=1; AL+hErELFWGlgHg3NrWM8bxE+CEOoB2hMX1RTbmIas8ZZxXVt9GFDzmNuVs0BjoeeMV1q0bP77JXZ8VTcQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8IbVnKCGd9KYcoYbYfMrHdjBO7eNpbPZFEHwZxNqkgwuuBNQ3D
	xbBhB9mMhkiwm5hUVtOv8Lp97ByvKF0tOlZBW6wpTmRpLf21W2PSHZuwoZI2eey3mtGH7jUIGbD
	5EVV2FJqmfN9r+kQDibVssPbAlysZTGmGtIZREHJkeSXmS3uele4ayqrn+zH62A==
X-Gm-Gg: AZFdTZcrHHgnNhMZslNzo0FjesM6jdnzY6eQlaCqZcgOq63ItYIiasaqYyZbNOjuRja
	2rJMqb/HYIYT5X+tNrWEJuK3Qu2kYINZFzPxiasALD8AARdnlVQrLRaYG9hM/RFhuuN8+ECXlMZ
	voGOEwZ7eFa9YH0t/Oar37Lwrhg4dmlHfJbryX8Cq2jl8UNk6C6Sp/DzcORrJITdHC7pdbaPxHf
	BLWvjBy6Flo9pcs8SGZwtII1EZCgOYo9YhKgVygNaJ8uTreZNn5aEed6+e1l3gP+JiBkYSiwiz5
	kDbIPKHLlzqih4HeQ6E8HygI6xX6gjA0Z5dpB3l66vCR+TVOEE3h89TVpdsj3ln3MRjrFQov9V3
	J58Q58GMF8FiA9/x+3dqmAoA0GsZ2KtKC5FY7o9WINOdbh5UyokW4PG8tqUXTKodiU3fy7WQ=
X-Received: by 2002:a05:620a:a7d0:10b0:94a:cde9:b9a9 with SMTP id af79cd13be357-94aef35cb05mr185508985a.4.1797000277519;
        Fri, 11 Dec 2026 06:44:37 -0800 (PST)
X-Received: by 2002:a05:620a:a7d0:10b0:94a:cde9:b9a9 with SMTP id af79cd13be357-94aef35cb05mr185504985a.4.1797000277035;
        Fri, 11 Dec 2026 06:44:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a14987sm586265e87.13.2026.12.11.06.44.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:44:36 -0800 (PST)
Message-ID: <8146e28a-ca5d-4709-a938-c27cdefd7ae2@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:44:32 +0100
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
Subject: Re: [PATCH v3 03/12] regulator: qcom_usb_vbus: Add support for
 pmi8998
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Markus Rathgeb <maggu2810@mailbox.org>, Rob Herring <robh@kernel.org>,
        Robin Snyders <robin@snyders.xyz>, Sebastian Reichel <sre@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261121-pmi8998-vbus-v3-0-91ba2e61a877@ixit.cz>
 <20261121-pmi8998-vbus-v3-3-91ba2e61a877@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261121-pmi8998-vbus-v3-3-91ba2e61a877@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX5r62LaSR6l6x
 8GsXw1insd0ctisPtkS3XP6rz86FGGG/euMsMKcKpBjgyBcoPEkWe0Owyy0QEp7umX9duSDJosL
 FVmfnM5xi0IxFOxfXsX39s0ocxQWIQ0=
X-Proofpoint-GUID: KFAPoXg04hcD2bQb5W51w-b654lHvaPi
X-Proofpoint-ORIG-GUID: KFAPoXg04hcD2bQb5W51w-b654lHvaPi
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c0c56 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=rMP0T62nS4Xgn1Rp0PcA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX2FgBKhFvDthI
 lyXvS3ue9bDf8MApdslrySxwwIcab0ECckMTn3xQNgCOswPr2CJl9UvycGtXzKibzJcNRKbEXt8
 TMSViu/ZexAYB+RaeV2JbfrxHEz/sfxr4LolHeQVpIK7AEJTcK2gVL++Kp79HFsezBGIz5d9Ovz
 TZrZ8H2KINUjxEZ9Rkga98DfwUszuIl9rcdePxKntp06zGDmbBR4pcwCZoSnRSuAQVyBCowjdhG
 ULlUJKF9TLDj0Q3/Ln7dQWS8lFW099rTHI6u2Kt3EEpXjF0wiAR5gD13kMF6H0zqjzzPZ07YfVn
 SFI7aIL3OrcdaZh153S3InMV4hL4gy7yVeLfR1R8+bxI6g/P1dSKwe3tVVx3MMYOsfKpIDShkzM
 lKJ/2QUfTM5WB1SkRdyw+1SKwgdk4NvlxftkouST5ml5XTAOWo3PxMkXkWEcB1PkpEK0EQUj04J
 ajekAYSdUXGkyPR9RCQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110058

On 11/21/26 11:37 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The PMI8998 uses different register layout, but due to the limited
> functionality of the qcom_usb_vbus driver, the basic registers are the
> same as the PM8150B, thus reuse these. Table of currents differentiate
> in steps and maximum 2A current. For more advanced features it'll differ.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
