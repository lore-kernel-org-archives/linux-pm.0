Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985118;
	b=OTIEGmq6309YLe2h3KWWpczsnct/gcTeYq3kEWB1oit6D6nx+RGSIuK8LvUwTWcuqZ9a
	 hik2lu/bnWoBLlRIjaHO8g3046WRUwSPyRERYUFVlQ03fhxc5qnlQeYzI9cfVJw27v482
	 iNQua9sJf8bT3vGTG5VbC0XP/k1c4EWlPan6JpRwmpJ1tzpBEZi2qfvaW2ZTGmCxGOCAt
	 a5nrNP2dsJODO/zKVI3XcjDw9GjFO6eTSk+UkvZDH8yqYpsulXJBhRl3TBiVQizlmiA37
	 B14moYv+iedPl+d/er0PA8fzrTcmdynzK5qq1dMriYqkEudg9215lvkJ5glzn1QMUmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985118;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
	b=q+pnyrf52YHJO/uzmbJe1aBa9m7+RCWa1BQ0j6Lz61HpgzuLm/abTtBRPiQttk9sy/jT
	 h4nt3dX8Nv2h7eqfA7TTxZ8NXH+53uWGIzbx8B4RAOowumKWF+XGnaRGdP0esz7flh3fj
	 FikCh1Tmxf2A9SX/anIwOO9+oQZMEUS2G1eJ8vEhnzhWmZ9ZoBOVGp47krPcsWlK6uUia
	 s5jeB17E/Nb5QpNRNI3zMhMaJewsZ0VLyArC8cU2UF5u2i3ME5JfU7K0n+b/xaosAhKkm
	 qXnjICn7ucymzXL8p52+YnOMYeqBnYv2HfxjW88gQx/n0oRH9XZTXipawT7JTu1lMiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BE7r+ZSg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DZpIkTqZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F9A606A32D
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 10:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99F9A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BE7r+ZSg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DZpIkTqZ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8ppHm904660
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 10:31:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=; b=BE7r+ZSgfGQF/6gf
	nQ3XH0DdopR3KEDeG1BJQlh/OBuSE/ZIvhub/hCDU51+amBjsz5lSNwBBv8b/fCp
	vqlKAMYU0i/T20Ke3Q7OxHTpUVchJtv39oHr03N/Rsx/rF4QMq+lbDPWmbzE2esE
	7LRoNbdSAgfCrtmQlbXDkWLe6Qaf1xxtb27cSJIkZbAbNZknAVzKndOW+KijFok3
	NpjhwaanLjHiIv8nOp5stjLDubf8bzIT6B0bftrz8uV9OkZS6SRgL14LpV/NcNGs
	T44qC3kMnmENSET9l2i88jUEydBrUXjuxo7sP/ldbubA89VZrq+f5NlkwdJ7rhGL
	/QaS+w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa16u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 10:31:56 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5476f5bd009so2953741cf.3
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 02:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985116; x=1797589916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
        b=DZpIkTqZ1fZx19Js07W7Vrt8bWxMDS5pOAzX/0xz+f1gZKheZ/+QV6Gz1SBooSe2LA
         9DjiZ3TX4JURY2aDmF7Beg70vfOQzwoxCsUvJ32nwLYazP4xsov+MQrLc9ZY3jT+uDkJ
         HloEANXdJ4ua7I4SYLPyFDRD41J9J/GshKPHCh7O4hevMNuhrXMi9/1lJdW1bUECC2pA
         TwWNGFCC9KLRLEX7k1HoSc7XAmFbz2QhGra8cGCqoPHXDki7KKj9INpqndOIvMqj9/35
         LbKLCDaWb0CXtXgSrk+nYVsiNoCbGpCIyfIgLBIkEg2j4pvxR0C+5+J7CWNIzwSYq7aF
         onSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985116; x=1797589916;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
        b=QJbgQsTSIVUsISCKHOfYQ8LVnv849PwuZlEHX0435lI/PTzXE94xDet8bIsedZDOU/
         5Xjqt4Yj8OD6LSslojtU0ua/sdJlYpmuvV0yClHI4nLK28c/FEHayX1yjBUhOK3KL/Is
         gwo85jaDy01dieH/v8gdUuPZPw/ctfQ/plV1xuG7zRutGmK7SiwMwc8kRrxcLPfhmZ+H
         eelbnoaS/Tj2pxlRauTFABxVjKnbSp+p33BKg4r+rbEe6pltw7B5ZOTBjR1zQXjQd8I4
         r/kyi5aezxhZkgxBgdw6iU0fHSDmH1LfZne78Lw1hcVFp3Ol/JrIvAKKb0H5Wa7ov0Ho
         xs0A==
X-Forwarded-Encrypted: i=1; AL+hErH7W2IiVtLe0NxEEjoklgjLFfsJhZ6Dk1+mlHWPu+8/V1ZokSdjeoNLdAaEEwO5hpIp0NOZTZdpKA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+W7vX/y86H1Gd8Aq+yYUChw2g6GKmcJlcmAZdVsEO34206JHeS
	QQjh+UQYsJghsptN4ed3+GYMILdYk6ihWF32YB6BURj8Z64NgTrsnO40MQUCbtnY71QJ8UzmKw4
	lWAkrv25KFfxyqe4gWEAAJ9GnLGV6ZnHzEkOPGOudDL8gSfIJRLaHn/rZ0LidsA==
X-Gm-Gg: AZFdTZd0EOmXC/dg28xnig7fbjZazOUQPElbELJmY3l9/ZBzycw6g6ZuSLKlZMg+d/J
	2Ufoiy4o11MLl5uLsTkWd+3JhQyJIFmPKieLraRR81QSNzWiFq2uJVsorWygIW5M82DK4SF6uxF
	UDsx/FSx41fRjgvA+aRZ964pGKyuqHipivkVug05nTqCaKJu2FIiqJQx1e+FEvIP/aNuNdNs+im
	6FFZmU6uFdBzXisfaNzkpEg6vrCooRESid/6MLm4MPC5r/wB85OfsmUbz8NSwGZtlU/4LrMJnaO
	cqzMdyoVkq3M8l7KaFskmZRTpH2eGLepr0R/9/Ojrqxml5F0FS9ZQ3ZMboYl0YyTzQwws3NKCXq
	aQTqnEOCVVjvNdQ/xKvWmC9bXuND6zbdJc5DOvUxJes9d9+wFbX0Ri7IMi0VhPi1U87IGYx4=
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr11950501cf.3.1796985115670;
        Fri, 11 Dec 2026 02:31:55 -0800 (PST)
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr11950101cf.3.1796985115204;
        Fri, 11 Dec 2026 02:31:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15fda1d28sm624404a12.13.2026.12.11.02.31.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:31:54 -0800 (PST)
Message-ID: <47579ba0-0048-4549-822d-688b9a8da106@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:31:48 +0100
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
Subject: Re: [PATCH RFC 2/7] bus: mhi: host: pci_generic: add a DT-selected
 flashless SDX55M profile
To: me@dawidwrobel.com, Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Abel Vesa <abelvesa@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Kishore Batta <kishore.batta@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Johan Hovold <johan@kernel.org>,
        Chris Lew <christopher.lew@oss.qualcomm.com>,
        Daniel J Blueman <daniel@quora.org>,
        Sergey Ryazanov
 <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211-work-sdx55m-rfc-b4-v1-0-760486466777@dawidwrobel.com>
 <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX6lGhpWIlCtPK
 tOyQZAl9T5HakfHUmUUXzJG2Fv6hAOSG9n0jLC+4dFQQvCW01NVNDFuEGkrMZCtXyHnhMkZvQ/M
 ZyA2lGLiby/g3ok+O/dzD3YiL2VHh4Y=
X-Proofpoint-GUID: 3O8-r1RDm3lrwFIa5PR86UFq00X5iiiU
X-Proofpoint-ORIG-GUID: 3O8-r1RDm3lrwFIa5PR86UFq00X5iiiU
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bd11c cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=br21HGidAAAA:8 a=ALsuQThUxScZ7_nNM8IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=rq5_1Q1BYlbxkLLkNd_B:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfXz77v96U6YNOM
 aDiUrEuVQOZ8rBRVBlWY1jFjIsa2pQP3sluQVYBqMZ50T3EtXFSID/EoAHZ7CNvnyHgqA87Bjzd
 azi+d6Gbe4EvEOsBeWF/GxfrKDvVb6hrOp/prHnGO/asNfdlQndoguvDclMJqC9OqTiAmr/XlkF
 UoKbHWmajCectzM+D2GsnFa51GPKEsGRe+S/WKaoTlBJlYYq9Z972k2dm8ESeWH6Ve8zA2ul8K1
 Vn3i/fU8OrsYSEHIXGQaZcVUGyTscjuRTg6GYHqBxH1VgIz/dfsV/OQL+dzP0CVItDZtqnqgYkm
 QoEo29NUItxqUVq8UPzYi2pUgiR3rlUj35WDJ966NCYXvash1s2pWcRkATkj2O8VVfD9qSqHM3T
 rOlp/PvCVuuUSNqCRzOTaKz300tKQkQZKvsgQhk3zR/3qHQYeFsPtJF6gOxaLr8gUmVNLlqpU7C
 cdoNFQCxWMz54API2iQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

On 12/11/26 2:51 AM, Dawid Wróbel via B4 Relay wrote:
> From: Dawid Wróbel <me@dawidwrobel.com>
> 
> Embedded SDX55M modems without flash of their own boot from the host:
> MHI pushes sbl1 over BHI, and SBL then requests the rest of the boot
> chain from the host over Sahara on channels 2/3. These modems report
> the same PCI IDs, including the subsystem pair 17cb:0306/17cb:010c, as
> the on-board SDX55 of the SC8280XP CRD, which boots from its own flash,
> so the PCI ID table alone cannot tell them apart.

Can we not discern them by the fact that the flashless one requests
more images then? (i.e. runtime detection, no dt flag)

Konrad
