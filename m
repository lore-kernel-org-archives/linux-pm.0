Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143466;
	b=nR0NHdRWgWuErQJ0AJY8kfM3qoIXkV1OqYgwRfW9jEpboBaT/uDUq4iFcE/ROR2atru1
	 Z5vgC7Z87CGwhGemS1rFbZa3k2j7yKUkORapznFo3cgXWmI5cubtTy28Ova9Cc2S5Q+no
	 TBurO5/nmjgjpaIvm+f5nVKf3Z0kI1TitCWWWwl7VHPBHfz2AkFuCK9lEI2HhhUj3stwo
	 yP0rVNy0Mya+DeD8O8Rajo017w3WSYtOxpn4WP1yJL387Sea4bTPHAlyCRA+FmVQhp5Hl
	 pLXLIGkymz99Ova0jbVDgGjJEjHs2UIEhduek9QnZ06R+SQP9s3NmdCGL3NSrpE6+ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143466;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3AAhOdxZe84t/XboePLgxLXG586yvVLmf1UwO8PucL4=;
	b=EMQxnlp5zzIiOrdAnqTX6MwkfcKxX5shc/nDp2c1Xr5rjZfjqb9LZnna8K0WSruw6EpG
	 w0IHMSBnMbm74MnDOxRbD1lI2Dpd89M12sj/zHBmeA/39cAqo9P/A730Rw+Czfxy4T0ad
	 PXJIQ+c7lcumH8YPT00p6gMoirER0LHajsPd9MDaUmy96sD5fyoTn4yJy7kNz667OM/Jx
	 9+sR/nxAF4vlteXAANVtwvDl26FErf4sjPvYVHVD7xyXC2UHIX8KHg8Fgxqgdz3F/7o89
	 VXuZ7bIvzZqcBu+CyTvhOnlMUPD6yz++eW3gE70C10lU4D5WYtO22RO38rH0ZTnfNzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYkzTcEz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A7SeGCK9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DEE0606A322
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 16:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DEE0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYkzTcEz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A7SeGCK9
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6viM1451498
	for <linux-pm@vger.kernel.org>; Tue, 1 Dec 2026 16:44:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3AAhOdxZe84t/XboePLgxLXG586yvVLmf1UwO8PucL4=; b=XYkzTcEz3fX67mLA
	oG+Q9CI+/ZJjZ5zmfNoPErHQhCH/FNHa/4lBLF9pQt7v+vtEhG477ULZZ2W5Q9cp
	bUW0b5OE8LthJPoxGuAAigtFWCHpeKClny9tkx1VIT9a/0kJLXGxDDG5bvM3rQC8
	3SoAdbep8RUy/oLr4an6uhnFewwUcFGvN16hYt8ubyA7Wjl5qtjkJ7xR/WVaKG5Z
	eek6Gmffe5NrBZ8CoFHvsyFryeEw13MSyhrhJN05fIKvpEA4BGPHBZxxcU14hVPF
	+tROrC1MufE5SEYLbLKdq6BV1RH/yQuHqeTp2AoB8NyHWsK2PCdNbsXeMshqwLev
	zguD3g==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts3302-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 16:44:24 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4ed72293aso172828307b3.2
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 08:44:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796143464; x=1796748264; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3AAhOdxZe84t/XboePLgxLXG586yvVLmf1UwO8PucL4=;
        b=A7SeGCK9H9Sw7WMOUX/TPvuPS4HjDdjxJydDTycWqVtWSKs8XnN6oTO4eaNUxXomcL
         fD+3mY9zJwYiodlTEOoXJF5p9dcT8RFMwOFnBbCBb/VLNRD6E388JnA3Q+PTph9uBjYN
         VC/KuKK1t2sVvTm9Wn4Tws8yUi7vme3SUP6qVaukgixuU/ir3ItLvkRnaxJhQ9Y2h3wu
         SMAbLukHXM83BeBMFGLFuV6NN7AROwfTGtlN9w6PGvuVhfvub1uqti4xqAVRkSuyuXz5
         eX62I8gRaPJtbmq3AdpnHUQpnb5L5fGwO8uyXkkG2sn9S1fW1s1vIK8yGLIZmGyJQJJk
         1xCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143464; x=1796748264;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3AAhOdxZe84t/XboePLgxLXG586yvVLmf1UwO8PucL4=;
        b=yalkl1rls3DHYIargfC6GoPrQWwwrLhgqRiphZSe2Pv+jbY4IwnRJwasJsYbXIzD1H
         S6IMQA/jrSCU3yeX9swO5L7LnSUkeUe9pdoADAYGwwk3JPfPsGy4Rq+vO/GBATf+y2An
         7UnxJCzLURfZAl4E0yPadznuJpCJgamFDYhGb9iq7aYpOcaOUs8gSx9Bk3uNsmy3S+V5
         oWLtTgk4g4jiLgyBpUy3O+DQDHuPNUi65m73pVWzsO8TwmNn0BRJzx4E2CPHcEZzM7kq
         H/3LyoabhMMl28u+DQPQRbT7IGVikiHphfAp7rhZi+H2rr0U/K3I5LEp1BiqLQ5E/6hl
         u5qA==
X-Gm-Message-State: APuU4Z9XclLFpmpV9SGrUZPGvUE8GrrYcO++x1uORJQLEfJLLDYwLwJ2
	XEhw9Kb8uw3GbyaX2rL+55wnUfH63D+wmkKS+lFcPH1gGXLC61atmACkn/JCwWtk/x89XRdvrw5
	MtjlS+i5eFakoQrHOP/0OK4SrxNanYc6fQWb+tMME+a/iR6CvXdsfjl1cqVhutA==
X-Gm-Gg: AZFdTZfCB8AoiN0Lk1Vz59QqGkpvzpXx7rcnSL3HHjeso4T0H4nFv219yhM01nklPJZ
	yldLKzNJSCoPt87IeMcRPoMe9hteK9KNaqAvcqx5L4J3Nf3LZDCCCyq0+fbAjj/XuK4dZt3nSYZ
	pavF95pRcWpshD7STFHeH5nomdtVyd3ds9mXUHc+yFsJ5QsCoho/6/OepQkqNZcebPvkisJDe/R
	Hr95DC5wHrlq3H+msRHXE7pfsasn3/oVdu3Wc5wsvlKWdKLaq893tY/MAQIFBUqsoEtwMGUMK2l
	SxL0oGzS4/FiUJ5qdxniWy5cNMSKWKN9OOG3sc7l99OuH7AZBUTZqSFQSGnY14d1x3Ukayl2lUN
	zyKZaDQUruTu3/qIPQBSZ5R1P4Ri8PGdggYuSN2RejzMxD8ipAK/iDbtmYnXKFg4x/btOhMu98j
	OlY01goWqqAHxbbswYTeqSlZLuekfqLl4Zng==
X-Received: by 2002:a05:690c:4806:b0:8b4:d8f4:8cd1 with SMTP id 00721157ae682-8b52047e643mr139434257b3.56.1796143463652;
        Tue, 01 Dec 2026 08:44:23 -0800 (PST)
X-Received: by 2002:a05:690c:4806:b0:8b4:d8f4:8cd1 with SMTP id 00721157ae682-8b52047e643mr139434077b3.56.1796143462963;
        Tue, 01 Dec 2026 08:44:22 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:d8da:78b0:ad48:3b53? ([2a05:6e02:1041:c10:d8da:78b0:ad48:3b53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d60sm72565877f8f.3.2026.12.01.08.44.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:44:22 -0800 (PST)
Message-ID: <3159e4be-597a-4bf3-b61b-1cd300be2f75@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 17:44:21 +0100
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
Subject: Re: [PATCH 3/4] PCI: qcom: Recalibrate the PHY on temperature drift
To: manivannan.sadhasivam@oss.qualcomm.com,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261125-glymur-thermal-fix-v1-0-b93a9feae156@oss.qualcomm.com>
 <20261125-glymur-thermal-fix-v1-3-b93a9feae156@oss.qualcomm.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261125-glymur-thermal-fix-v1-3-b93a9feae156@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NiBTYWx0ZWRfX6gZWj449G0dn
 3ZlwURtuiS8EOhff7nS+VpLg5BkVf1MYcOO7yG4JIlHx3j1hUT653GNQctUNaIO+VoAdoRVw45J
 ea2ipCFkPiVB3yxbQdulYNy6prNYROcqoEPsEEYmKjaTj4dhq6Mior/iXMTAZeiBJoTWYUWcLjC
 DqqrWGX5ryK01rpDTpFIPsst1AEX3h+cjqPA1keoS7h1G3jd+kDTNqjVdZORqEjddxef940dhoM
 FFwlPY4iWPOXFJrpId12xgeBBxz1G+O9GZHbtXZVoRSovSw/XUqKYdUUM8uEIA0ZYaUxosORH6h
 tUeP5xzn1pW9G5KsWgfElYOWsIoGwdPnZ/7BtieCCZcRT8t2bo6GfPRRJAl6hFclr3kklDsv+JN
 mZdWR9noMXawY6hTduaGwDjKek2x/TSt5BcaEz/KmFKFEonTIP9wzyJSY5p7OyRDmdEQp173bbr
 q0oNCQWQpE5cYHXRoiw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NiBTYWx0ZWRfX7AihQdA+p2vI
 T5MySzfohcdwP5Dy+J8mF34KqFoV8Aj+jH8Am5bE2h/q7PsgfUdgMYzjKt+lBl6y7x3gE3A6ELt
 bjUxepqf3i8ldThB8hy/Uj822IspQXE=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ef968 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=--itUQ8Ax_PAFucu8LMA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-ORIG-GUID: P8n-TgciV8iwfIFGJAjxHl8_mcY6ByTS
X-Proofpoint-GUID: P8n-TgciV8iwfIFGJAjxHl8_mcY6ByTS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010066

On 11/25/26 11:17, Manivannan Sadhasivam via B4 Relay wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Some PCIe PHY instances on SoCs like Glymur benefit from periodic
> recalibration to compensate for temperature-related drift and maintain
> stable link operation. Otherwise there is a potential for a link drop. The
> recalibration is performed by the hardware during a PCIe link speed
> switch, which the driver initiates once the temperature change on a
> polled sensor exceeds the defined threshold. For this purpose, the driver
> needs to know which sensors track the PHY temperature and the drift
> temperature.
> 
> First, get the list of thermal zones and the drift temperature by parsing
> the 'qcom,pcie-recalibration-thermal-zones' DT property. Then record the
> current temperature of each zone, which is the reference the drift gets
> measured against. Then schedule a delayed worker thread 'recalib_work' for
> every 5s to monitor the temperature drift and initiate the recalibration if
> the drift happens.
> 
> qcom_pcie_recalib_work() does the actual work of reading the sensor
> temperatures and performing recalibration when required. The worker
> compares every zone against the reference recorded for it, and if none of
> them has drifted far enough, it skips the recalibration. Otherwise the
> worker performs the link speed switching by scaling down the Target Link
> Speed to 2.5 GT/s and then restoring the original Target Link Speed. This
> forces the link to run Equalization again, which recalibrates the PHY
> against the current temperature, thereby maintaining stable link
> operation. Equalization only runs on a speed change to 8.0 GT/s or above.
> 
> Finally, the recalibration has to be stopped across system suspend as it
> touches config space, which is not reachable once the interconnect paths
> are powered down. So cancel the work in the noirq suspend callback and
> rearm the recalib worker on resume.

This implementation introduces a separate thermal monitoring mechanism 
in the PCIe driver, including temperature polling, threshold management 
and drift detection.

Wouldn't it make more sense to handle the temperature monitoring in the 
thermal framework and notify the PCIe driver when the temperature 
deviates from a reference by a given amount?

The PCIe driver would then only be responsible for performing the 
recalibration and updating the reference temperature upon successful 
completion.

This would avoid duplicating thermal monitoring across drivers and 
potentially allow interrupt-driven temperature monitoring instead of 
periodic polling, whenever supported by the hardware.

Temperature drift monitoring is not necessarily specific to PCIe PHYs 
and could benefit other devices requiring temperature-dependent 
recalibration.

Another concern is the thermal zone lifetime management, which is 
currently a weakness of the thermal framework when thermal zones are 
accessed by external consumers. What happens if the module providing the 
thermal zone is unloaded while the PCIe driver still holds a pointer to 
it? Without proper lifetime management or a mechanism to notify 
consumers when a thermal zone is unregistered, the recalibration worker 
could dereference a stale pointer, potentially resulting in a 
use-after-free.

How is the temperature drift threshold characterized?

The implementation assumes that the PHY electrical drift depends solely 
on the absolute temperature difference since the last recalibration, 
regardless of the temperature variation rate, the absolute temperature 
or the thermal history.

Is this assumption supported by hardware characterization? Could a slow 
temperature increase or prolonged exposure to a given temperature cause 
electrical drift that would remain undetected by this mechanism?

Additionally, with a polling interval of five seconds, transient 
temperature excursions between two consecutive samples may remain 
undetected. Could such excursions affect the PHY calibration even if the 
temperature subsequently returns within the acceptable range?

Finally, updating the reference temperature when the recalibration fails 
could mask an uncompensated drift, allowing it to accumulate over 
successive failed recalibrations without being detected.
