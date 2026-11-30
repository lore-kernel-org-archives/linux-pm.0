Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040567;
	b=fO3xdOttcEf6EUEzxrpkiuFKjuZ3Zvll5pbidZ+bvaznwpw13sloABEvkLfixwAraYoA
	 GDgNIwCGLgSknYSgJ2b4HIKREbfaNYiDWwQ1SKxFvw9Tf1V/I9JoiPEpBiQ+5ZRWBktjc
	 /9MAYHtFawH1AXJrx48VwmSJp/UWVauija9Ulx7OBd/jVZKpRmIFpqnuDvL3OErORggar
	 QQKQvOzQMUGZwWq4gEp4Z9jlzD2R6a9ljC38nEBPcveb805To57Y2MLg5y5ZJYnJRCHrp
	 9rT85U8HgSqjYvGRyMhWWd7BeR/sWpcPTy4BtykJ+1n6vc3C2aRyjqIPjNpNYMUQUMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040567;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=;
	b=G3or8kpb3x3BZq6koehaovs98xrUYmmLtdPNJMmGss7BbcrP7+/xoY6J1E2+Gf8nD4sZ
	 WFdsUM6uT3LtDdKh9DkheF+ERtZZRtqXivOz00vaX1JD4kM1jLZWqpL1VH0eaAg+xKEkq
	 TTPzd7SW36ocob5A5ShePVHz8gYpuHxGiFuOXENv682YIvJKj/bGuEFZrateyDQ60sPED
	 +WN/IhjkZNZAnDLKpRH2jc/Xes4pKld3RQzM6AaUH+uB3PBNbO0xC/LVAo8VGOArdY+mR
	 hlmLZ4TOsbogVvZtYINzFc3n8mF3VLflGL79FuvpgyKo5iGxWTWE9qyteWN0E+adTZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PPDyInTz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WMbG/gu+";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C92606A68C
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 12:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C92606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PPDyInTz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WMbG/gu+
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VA2n367304
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 12:09:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=; b=PPDyInTzZ4KYpsd3
	9wrCDfJP8cbV1IUtXe07gMv5Wti3lLnNqbj7Lu2bM0koYFqjWtLW+SJdwOMhVDwY
	3nRCPGqaoYYemLeNtfQL2PMWT6oFWeJS/wxhOVC114tqiCIBfo7GE+m9yRB16Fye
	wsteg3VuERvekXWfsCavq2s2OrmP3xOKWUngnfM5n04Fm2T6/u4mufyPSKPY7LhW
	Jz67k0U2YXGydJ0gdcFNuOE8RAyJxWMA8fQkz68f3zOvmhF7b0OrFBlhrWmIrwD9
	qN/HYPAb81XYPkOJ0lqGsNh3YacVuNKNxJ/aKR7Pvz/0XmcaTYRMnXPSq8xYonna
	iKpjhg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1t1gd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 12:09:26 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495f7e03b9so93747485a.2
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 04:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040566; x=1796645366; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=;
        b=WMbG/gu+0XTJh6SJBwkDT0bQSHWwUQkLJBp4LTnLwL9kgzRgAIoUz92QLZSHwqYBq6
         Mxb45kWotNDF98HwbAqiq+M0ds8piBYPGrCXCmbIhV26QvO7ZiUT7m3OX+sKk+PAc2GC
         HiUul86i5bTftV9jriQ5xe9pvy8EazLHl0IlNFsCpx1O046ZYIdCGGjea4CQDj1Weldc
         JYCUKw0EGVUbCTnln+TGW1R2c6BW4piz98JzsZot6DdThpIJWqa7cBkOwykwo8pzqsNp
         3lu0cmxsCw8eUbl+md1Rl/DKL7Xc5uZLnDcwrjlIMU6rwHuix/XC6FJ9dUe4SB1Os21F
         Q35Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040566; x=1796645366;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=;
        b=ZXOTsqOUQr/73hYJW8j/JyMu52h89IIW7UNLkcs9BKsjxLyTuSpqH7HfQlc7PNoOmO
         0hOY/ZYU5fD0MOxmknJXPS0CzwRXEY8wHwnJ5TtziQkK+v7LwjSwfTENhAt1YpaNJeN3
         cytoS4Ey9V/C0MHGAJ0DLKNLPwtgRcIpz4cH9nB13YdrzA47LiyjNomaxlZNQN9a7lfD
         k6CstilcNnDZcXOIDXENTk13XJvZE7Xj+cYWpn3eQRFXI4f21qWHF0gJNUWnxmdepTOq
         FGjhgz1Q27cxV//4AGc0S6R/US5iku4kgFMNDthEtkAs+3Lyj7ixJ9ERKq3kWOf3kEnN
         F1Kw==
X-Forwarded-Encrypted: i=1; AL+hErFttc5941yxTFew64Jud5N2vQ5JiGw1B75uOIBcJFPMNKbsbG3Il0H2zOBf4hw9kmtm38CG1kkiyA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+FFLDb2e5wkioT52eT2HSt0vgIZ5sPuu+d2PQeF6G3Ddz57ubR
	BKO3Lw+fZ4QoGVZv3NhUOIssSp/UWope9jb+gYt7wfc/s/hUKJfYxy4jdUe65j5SPkSO2kOPaTb
	w81CbSbWwqCLqcyQjb1SQfmKrNBhW6nwYbhocLzvR/xgZgjyvmIH1XadqnJ8AiQ==
X-Gm-Gg: AZFdTZe3oySKLWqybQC6DLPebRe+icW2zFy5BDLTRAYZo2Zm5p/SUKiqlLntSPBKw/P
	9pcvyzfVACg/vcCCMkKcIPpB08PER5HAAYcMYbHxdLkSya9B1xVQ6e2WA5yRuMZZw8Dp5GVEST5
	4j8JeunD0IUIpiK1PbaZsgd41nAnlHD8JS4oj0nHz1Is0GiXJUt65e6RlaYXm4NjZ+klu1KwPd9
	bEd4WVjLyRhVG9rASDGDjFWQSPi06fpUGHcTibea6W5j/iDZBbejK6SdzMIndm/298k0qqcwAo3
	IdPujKgqEn2SztxfmGwcoIBR4dDV4kfMj5OpEF6otIh9VgPhVFTzT3d9qhDAG4/5wDVqMrSKHga
	DVps7XgE4HSKZZLCcpW1UNFxwNOuB6VeP89ZJQqF2dRuEq5f8EBtZ/glJyzdPLRHwt8vCQzo=
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5534602685a.3.1796040565313;
        Mon, 30 Nov 2026 04:09:25 -0800 (PST)
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5534597585a.3.1796040564784;
        Mon, 30 Nov 2026 04:09:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfeda1sm1206494866b.6.2026.11.30.04.09.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:09:24 -0800 (PST)
Message-ID: <34fd1f24-0bc8-4b72-9544-ec4d74312232@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:09:20 +0100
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
Subject: Re: [PATCH v3 14/14] arm64: dts: qcom: Add Samsung Galaxy XR
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com>
 <20261125-halliday-dts-v3-14-5c8311c0b70b@gmail.com>
 <87280d80-9047-405b-8dcc-11276d34d2dd@oss.qualcomm.com>
 <20261127231445.3623202-1-lightofmysoul@gmail.com>
 <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
 <20261130103715.791471-1-lightofmysoul@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130103715.791471-1-lightofmysoul@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d6776 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=jk2iGotJ2Xi8wipvegsA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: j2mNZzfGarzSSpBQThmbyRO1bfdOnp1Q
X-Proofpoint-GUID: j2mNZzfGarzSSpBQThmbyRO1bfdOnp1Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX1y42vDuJ222b
 uly3gQKXSFvka4cZtqJvzxzh0A/mTwMBaSavLdwQ3kUV7uR0dtc/LZUDLSkfkkrwG5aaUDc5aDz
 YJKpn/n7cuoAGwddK22X0J894f9Y5X8RTLcFaIuXys2E6Xj8GWAewP4T7MZuM7aHO7tc4KDcBCf
 rWbfQq4iKEqvdIEUyG0ea6lMxWnN2EoF/HqQiBgt9GmBZa0cncauKbLSHP+zG/pT6oIQw/WOps6
 fxrwQGhkYpBcOdl7Klt6RGCjKWGPrkiADX313zAmPpqMxdAiwSFpDSmkIScOQ+RhHwVG+NQAlb8
 BggjqIKwpDc8pAOp8kPQA/z74mqQdEPjcbbRaY/EzZ0KWT3k14TNxQvYakN9WgRauQhFTrXpNDd
 dbh8jzlsG6f/yyAUJ1j8bdjWtzGTdZJ2slZphK568jeZG1jvs7YlQ0gAOdWXHkY5oj/vU+rW18d
 9ZBmrIqMxj/LsTE0CMA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX5AZKg+/8KKWq
 lM1nVInncsSr/vj1EdGtwU3zesmuTIboXRXRsYLwFndvo3nrbY29hT12DWuE/NtD+TMDxd9u1Oj
 ALLI8GsWGYbVDPOMXRDm2Xb18nrwLpo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

On 11/30/26 11:37 AM, Stanislav Aleksandrov wrote:
> On Mon, Nov 30, 2026 at 09:40:08AM +0100, Konrad Dybcio wrote:
>> Do we know if all of these revisions shipped in production?
> 
> 1. The vendor firmware has r00-r22 and r25 devicetree overlays.
>    The bootloader selects the highest one that is not above
>    the board id.
> 2. My headset was bought very early. Its board id is 24, so r22 is
>    selected.
> 3. The r25 overlay was added in a firmware update (I610UEU2AZCI),
>    about half a year after the headset release.
> 
> So, I assume that only two versions of the headset were sold: the
> initial one with the Sony panels (rev22 overlay) and rev25 with the
> Samsung panels. I do not have a rev25 headset to confirm it.

OK then it indeed sounds like we should support both. Let's
split it up.

Konrad
