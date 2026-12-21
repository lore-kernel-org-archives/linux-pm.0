Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854692;
	b=TKVHON/RYLV5FtExMgF0C43zHY03GxvmLWc7p0G4WkX679rRTXDQPjeiEr3G6x+ZoM6K
	 si0m/CrGcuae3B1DcWncHjplTeKuSNDkMZUt7QyJjVjizpCyoqjTgpEBq8mvJAVL7ZqJI
	 llfTlK1gv0IHTnJhszDQiIB/8BEoL0/YMdmNdXamvOoKAq7h3YTcMSxlp5eQ/dmF0kNT+
	 L5ymXXYCzCmyfLImBGKVvkSBVUkNv5P1tz4kEDP4D418PJbi+tl0bQ7WLbjqQaxCYVy5+
	 cHngboZPdqwRZXd0QKlIHzheROXzbGqHnNd+Qzyk8999kRSejjIOBgbZxy9jzdRNFZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854692;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w5+Cv5tl4UUvWrc4eucqxZWCfWLlbETceFChwLbUaKM=;
	b=kX/Uo6NcdoHbcX+KVag9rXlcDgFAyqCi4iNNGHSaftMc04hLWL9CzNKno5awKe7+Kckk
	 V/4h+C25Gn97/UYpObE/pzzqGolLku2AK35TpE2zW3mA5fD/bYRoM9+A9Qe0AaKqQ1dPb
	 HZAFXG4piVuVW1pBcFvJ7kDha+ZTPDE8r6Vz0B5TErO1EGREwjzSjW0hPKsDherlLBJ65
	 vvXgpyREuNtUlh81eoWYzpHvzV6Huoh7EcxptJkpZllVagaoXb0Eg+O/gZhk8ukNnAEOa
	 m7n+43qj1RfqDF6uDg2MciePk+dG+2q4UMhWRtcGFFbOKgk0J8KpY+3t0zCRzknwFSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="h/5lYMP1";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hZ6q+c2/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC42606A339
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 12:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBC42606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h/5lYMP1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hZ6q+c2/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVCR64068158
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 12:04:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w5+Cv5tl4UUvWrc4eucqxZWCfWLlbETceFChwLbUaKM=; b=h/5lYMP1n+s2O2l9
	/K+bbG9vdtOfd7QgWZh/Kia9gqJn8dFGTl6n2fKSCjtoiE7zGLJJpyur3AfkUyTK
	YrX0R9BC6veXAVLV6+imABTCxfe+rouU9mlREz65EOwGHDS/8n0YWAQR1Q8R/JTX
	IwDxDAH3Vzk0+cpDB32dwrXmHe9ZiEutXprAE/TB3cM0D8WJgHDd+nNUIBjMyqVK
	AuHLFskFvyNgwiWn4sQTcViQ3aVkB9eJP3J1/YVcrkPg6A5Np884aEZkr6swQsU0
	pvcIb9J2d9mf1ch/8lmQIk6bvvurm4rgpfYCftXnjXMwpD1xebEQ5WX1HGZSJSSu
	vrVKdQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6s7qq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 12:04:50 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd652c0385bso2948617a12.2
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 04:04:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854689; x=1798459489; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w5+Cv5tl4UUvWrc4eucqxZWCfWLlbETceFChwLbUaKM=;
        b=hZ6q+c2/onCWWiOl6qhLWdgPwtx/8DEHsvIde1PsQ1jDoTwENT/4aNS0f1F/UWJoKy
         dRdVZDxtbp8Wk63CiUwZdJUlyy/kAm7StJyGg48joWZk/aN3sxc5S1RLnEXRT5pOgT3C
         5EKxmGZave9lfsVJeOyZeAAKkhsA1VN0fdHZHiOc4KZ/s87KVyguJqSGG0GCTwQZF4QK
         B/S9yqDWdlSo88u8BbBpKLom84VT9XQOuwtJTnOLKBUWtXqpl3EnSNlmbMJxczrmRHGo
         zTddbTiRvYjAAGdZ2JAmPRS8Aj8/2kJcX3O3N+fesxBaGJLbpEMJ08tdBhi0vE7OGfyF
         93wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854689; x=1798459489;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w5+Cv5tl4UUvWrc4eucqxZWCfWLlbETceFChwLbUaKM=;
        b=pHAqsdLpqIJBjpY/I5mRwoWm2sQKHCZW5fV7C/qgHSSQ2OERii4if1s6nIRyP0ADRl
         /Xw7/hCtRwoHeWRl9HUYRmOghjsQLNJXXhu2XlOWiiyCjUA2WKgsGxjw9f7UqHBuywC+
         tKAq1wngPzCiyU592q+lMhvPkZKHFQITH5WTa+weXg1ERjdDgXkdA5SRTsQBfNmu+I23
         a8cVtZyxUqKiWQQpWK4JRD3mr+qlvFR6IHmNL8YY2UfSGfwp8gH2IS5vu6ylSCPTT6Z2
         gZO+bZrW7m/LlZ38g6upTsUBzVKaSIzE+uwDfKYDSnfdP9fJx2VqU/aisegkDqfBguWR
         XWmQ==
X-Forwarded-Encrypted: i=1; AL+hErFaoca0jpU/lzCzIfHTyr4m0kpBUxCzu5uSb+hO04H6tkuVHS3vBypg6D2JwWEphjpuphoSmbRDgA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/qejiEIri6Lfm3q0H8B1pDHfIiZ+nFfA8bQDEbocOTZsneMsh
	VSi82vvqdk1hzNFmrhoGT96IdSQR0AQm8KxTryiKCk1hswzsZf6Zk1hReRUuaHFmsrXgIR2uhSy
	LcREtRFmqzhm8ZEaXmgCqdkMEMXU6Uefuq5YvjwfZRS60UvnLpKvhObfNnJgvmQ==
X-Gm-Gg: AZFdTZc9ZG2CL+zNOv3YbpPTsAR7trCUmJFu+Xrqqzj4CPUsL1/zrcYcbm6oBEgS/6Z
	YEyf3Qf6VsVYqOrkBC/3IdPY5pMhuXLOxL0tsB34JLMt3MMAzbFPB4lGzvR3U0yi+cCXt4ZaLmP
	fvaliAxi7NRAdkcHnoGU5M5r3V6csg9dBvQEZHQQ3QAnRdg0v829kXtu2ufaxtQuQEKAGYv8QXL
	6RAXnVnV1VxhxT4bY1OhTExpiGP8agKEjafYEgbPXfMClIGZFNhACJ+S/RhGJkS29sH3d3YZuVK
	EyBtgS6ihVi4Udvx/SZXHNKoyNN2//sYxT4WPnXDqtcwkpHZ8YTL2ZVkvdkV+lCnNMdjpxS+ZaL
	IWL+8/0xJX5eLZBSJQ1tMP3riZZckDHjVQAr/Tnvv3OXRo83YILqc0aqNx9ijdFaqfbYGIpDScx
	2grDa4KFas7DcLpyOSKQ==
X-Received: by 2002:a17:90b:5890:b0:3bb:719a:c085 with SMTP id 98e67ed59e1d1-3bb719ac32bmr3153990a91.27.1797854689109;
        Mon, 21 Dec 2026 04:04:49 -0800 (PST)
X-Received: by 2002:a17:90b:5890:b0:3bb:719a:c085 with SMTP id 98e67ed59e1d1-3bb719ac32bmr3153967a91.27.1797854688463;
        Mon, 21 Dec 2026 04:04:48 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb719a2b06sm4142923a91.2.2026.12.21.04.04.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:04:48 -0800 (PST)
Message-ID: <eebc1834-56ad-42e0-85f6-e15f91a99a84@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 17:34:42 +0530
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
Subject: Re: [PATCH v2 1/4] dt-bindings: connector: Add PCIe M.2 Mechanical
 Key B connector
To: Alexey Charkov <alchark@flipper.net>
Cc: Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-pci@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261122-pcie6_fix-v2-0-2e0fe615d90b@oss.qualcomm.com>
 <20261122-pcie6_fix-v2-1-2e0fe615d90b@oss.qualcomm.com>
 <CAKTNdwEFSDn4K_15pVK7=ZEWwanHQ284R4=spWWLCB0UspEMow@mail.gmail.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <CAKTNdwEFSDn4K_15pVK7=ZEWwanHQ284R4=spWWLCB0UspEMow@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfXyMXWtyMHEygc
 90/7VR8lkDU5OA+ZxqkvnYXrN1GO0j2HV0Y7i+r9rGG9Y5UO+fzgbISWRwbZDya5weoNHta4Tgn
 Rj+hlG7iAxE425v2xUwVhnws+4RyRAc=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b2915e2 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=H0spR9k-d2aOWSVAV3YA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: _8GGZTxYYwSDS3jvRc786J4URHRqcc_N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfXwcqt2XSUtRvQ
 kxla40u5V6hmTSM7+ha/oED81ILGoA7cBDMU674dbd2j3pGjl5zSED9h1PyEVFDvDwJmuTr1ch2
 7rUR3HpXrRZcTY27afGyFYu1+cz2sLSBAUmjMJ8uH/h5hA9DfRF5ODGIUsJfDcHPeK4VZ+e5lRi
 7hNExmogueD41kCtZftK/TvFVh5MUgBvfJpNaakQHREkDG6/Pa6Kpx6RwLqxzoll/Q36K7TLryh
 rnB4uzIMmtw/CiLjKY6ajVkAWl84rkmwerpsoN1N0v2okpWwjGvBm0k6mDJ85JR/favYzOpgsH6
 z2KYkjcWshwTfyC3IfL7tEFDIZZt1hsaiqkwXlbpBn2kmsYpz9BYpR9qmx0Gbi8T1kV1/k5yrDd
 gfqLlbYWmyw5PepIENlU8rl6MDrRPICIPZvWTXwWoQ1ZsgC6Ms1bKMfGWlwYc9zuQHMR2rV3Tqm
 JcWJxYN2EfxnQa8I3qQ==
X-Proofpoint-GUID: _8GGZTxYYwSDS3jvRc786J4URHRqcc_N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210030



On 11/23/2026 3:34 PM, Alexey Charkov wrote:
> Hi Krishna,
>
> On Sun, Nov 22, 2026 at 10:46 AM Krishna Chaitanya Chundru
> <krishna.chundru@oss.qualcomm.com> wrote:
>> Add the devicetree binding for PCIe M.2 Mechanical Key B connector
>> defined in the PCI Express M.2 Specification, r4.2, sec 3.2.19.1. This
>> connector is used to attach WWAN Adapters to the host machine over
>> interfaces such as PCIe, USB3.1 Gen1, SSIC, or USB 2.0. The slot also
>> accepts SATA and PCIe SSD Adapters, which use the same pins.
>>
>> Interfaces that share connector pins are described as one graph port
>> per pin group, with the endpoint number selecting between the mutually
>> exclusive interfaces.
>>
>> The connector provides a primary power supply of 3.3V/VBAT, along with
>> optional GPIO signals: FULL_CARD_POWER_OFF#, RESET#, W_DISABLE1# and DPR
>> for WWAN Adapters, and DEVSLP, PLN# and SMBus ALERT# for SSD Adapters,
>> plus an I2C parent for the SSD SMBus.
>>
>> The function of the GPIO_0..GPIO_11 pins depends on the Port
>> Configuration, so they are described by gpioN-gpios properties with the
>> function of each pin per configuration documented in the binding. The
>> Adapter configuration is either sensed through config-gpios
>> (CONFIG_0..3) or fixed with config-state, which defaults to WWAN PCIe.
>>
>> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
>> ---
>>  .../bindings/connector/pcie-m2-b-connector.yaml    | 332 +++++++++++++++++++++
>>  MAINTAINERS                                        |   1 +
>>  2 files changed, 333 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/connector/pcie-m2-b-connector.yaml b/Documentation/devicetree/bindings/connector/pcie-m2-b-connector.yaml
>> new file mode 100644
>> index 000000000000..4760863ff4f7
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/connector/pcie-m2-b-connector.yaml
>> @@ -0,0 +1,332 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/connector/pcie-m2-b-connector.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: PCIe M.2 Mechanical Key B Connector
>> +
>> +maintainers:
>> +  - Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
>> +
>> +description:
>> +  A PCIe M.2 B connector node represents a physical PCIe M.2 Mechanical Key B
>> +  connector. Mechanical Key B connectors are used to connect WWAN devices to
>> +  the host machine over interfaces like PCIe, USB3.1 Gen1, SSIC, or USB 2.0,
>> +  selected by the Adapter's configuration pins. The slot also accepts SATA and
>> +  PCIe SSD Adapters, which use the same pins as the WWAN interfaces.
>> +
>> +properties:
>> +  compatible:
>> +    const: pcie-m2-b-connector
>> +
>> +  vpcie3v3-supply:
>> +    description: A phandle to the regulator for the 3.3v/VBAT supply.
> The node name doesn't match what the spec calls it ("pcie" seems
> redundant). Also, can a module have separate supplies for its 3.3v and
> VBAT?
Per sec 3.2.2 the connector has one power source on the same five pins: 3.3 V,
or VBAT as an alternative for WWAN modules. So it is a single supply. The
vpcie3v3 name follows the existing M.2 bindings, as Rob said.
>> +  full-card-power-off-gpios:
>> +    description: GPIO output to FULL_CARD_POWER_OFF# signal. This signal is
>> +      used by the host system to turn off the entire Adapter. Refer, PCI
>> +      Express M.2 Specification r4.0, sec 3.2.13.1 for more details.
>> +    maxItems: 1
>> +
>> +  reset-gpios:
>> +    description: GPIO output to RESET# signal. This signal is used by the
>> +      host system to place the WWAN Adapter into a power-on reset condition.
>> +      Refer, PCI Express M.2 Specification r4.0, sec 3.2.13.2 for more
>> +      details.
>> +    maxItems: 1
>> +
>> +  w-disable1-gpios:
>> +    description: GPIO output to W_DISABLE1# signal. This signal is used by
>> +      the host system to disable the WWAN radio on the Adapter. Refer, PCI
>> +      Express M.2 Specification r4.0, sec 3.1.12.3 for more details.
>> +    maxItems: 1
> Shouldn't we also have w-disable2-gpios? The first one typically
> controls the WWAN radio, and the second one controls GNSS.
GPIO_10 is W_DISABLE2# only in Port Config_0..2 and HSIC_STROBE in Config_3,
so it is described by gpio10-gpios like the other multi-function pins. v3
points to it from w-disable1-gpios.

>> +  dpr-gpios:
>> +    description: GPIO output to the Dynamic Power Reduction (DPR) signal.
>> +      This signal is provided by a host system proximity sensor to the
>> +      Adapter to trigger a reduction in the radio transmit output power to
>> +      meet regulatory SAR requirements. Refer, PCI Express M.2 Specification
>> +      r4.0, sec 3.2.13.4 for more details.
>> +    maxItems: 1
>> +
>> +  alert-gpios:
>> +    description: GPIO input to the SMBus ALERT# signal (pin 44, shared with
>> +      GPIO_2). SSD Adapters assert this signal to indicate to the host that
>> +      the SMBus device requires attention. It is not present on WWAN
>> +      Adapters. Refer, PCI Express M.2 Specification r4.2, sec 3.2.14.2.1
>> +      for more details.
>> +    maxItems: 1
> It's also GNSS_IRQ in Port Config_0 and Port Config_1, so that should
> probably be reflected in the description. Or maybe treat all
> multi-function GPIOs (GPIO_0..GPIO_11) uniformly, and either define
> all alt functions for each of them, or none? Otherwise, this one looks
> out of line with the rest.
ack.
>> +  i2c-parent:
>> +    $ref: /schemas/types.yaml#/definitions/phandle
>> +    description: Phandle to the host I2C controller connected to the SMBus
>> +      pins SMB_CLK and SMB_DATA (pins 40 and 42, shared with GPIO_0 and
>> +      GPIO_1). The SMBus is only present on SSD Adapters. Refer, PCI Express
>> +      M.2 Specification r4.2, sec 3.2.14.2 for more details.
> It's also GNSS_SCL/GNSS_SDA in Port Config_0 and Port Config_1, so
> that should probably be reflected in the description.
I will update the description in v3.
> On a broader point, I see you've decided to keep the "slow" interfaces
> and GPIOs out of the ports schema - is that intentional? I'm afraid
> that would make referencing e.g. the audio interface provider more
> cumbersome. Maybe we need to define a DAI subnode for it then?
You are right, and v3 will describe them. HSIC is port@3 and audio is port@4
(endpoint 0 is I2S, 1 is SLIMbus). The SIM, second SIM, COEX and antenna
control signals are port@5 to port@8, with the SIM socket, the Socket 1
connector and the antenna tuner as the remote ends. The GNSS I2C is
i2c-parent, as it shares the pins with the SMBus, and GNSS_IRQ is gpio2-gpios.
I will also add an audio subnode with #sound-dai-cells, so that a sound card
can reference the audio interface as a DAI, and keep port@4 for the pin
wiring. v3 also adds viocfg-gpios back. Do you prefer only one of the subnode
and the port for audio?

Let me know if you preffer any other way.
> Also, should pinctrl groups corresponding to different interface
> configurations be part of the binding?
pinctrl-N and pinctrl-names are already accepted on the connector node. So no
binding change is needed. The state names a driver looks up belong in the
driver patch that starts selecting them.
>> +  devslp-gpios:
>> +    description: GPIO output to the DEVSLP signal (pin 38). The host asserts
>> +      this signal to tell a SATA SSD to enter the Device Sleep power state.
>> +      It is only present on SATA SSD Adapters. Refer, PCI Express M.2
>> +      Specification r4.2, sec 3.2.10.1 for more details.
>> +    maxItems: 1
>> +
>> +  pln-gpios:
>> +    description: GPIO output to the Power Loss Notification (PLN#) signal
>> +      (pin 8, shared with W_DISABLE1#). The host asserts this signal to
>> +      notify a PCIe SSD that a power loss event is about to occur. WWAN
>> +      boards use w-disable1-gpios for this pin instead. Refer, PCI Express
>> +      M.2 Specification r4.2, sec 3.2.18.1 for more details.
>> +    maxItems: 1
>> +
>> +  config-gpios:
>> +    description: |
>> +      GPIO inputs sensing the four CONFIG_0..3 pins (pins 21, 69, 75 and 1
>> +      respectively, listed in that order in this property). The Adapter
>> +      grounds or leaves unconnected (NC) each of these pins to tell the host
>> +      the Adapter type, the host interface in use and, for WWAN Adapters, the
>> +      active GPIO_0..11 Port Configuration. Boards that only ever use one
>> +      Adapter type should use config-state instead. If both properties are
>> +      present, config-gpios takes precedence. Refer, PCI Express M.2
>> +      Specification r4.2, sec 3.2.15 and Table 3-18 for more details.
> s/only ever use/only support/ ?
ack.
> Shall we enforce that only one of `config-gpios` or `config-state` is
> present via the schema, and remove the precedence description from the
> text?
Agreed. In v3 the schema rejects both together and the precedence text is
gone. State 2 was only the first WWAN PCIe state, so I will remove the
default: with neither property the Adapter configuration is simply not
described. I will not make one of them required, because a board that
describes only the interfaces it wires through the ports does not have to say
which  Adapter configuration it uses. If you would still prefer "required", I
can do that.
>> +      Table 3-18. Socket 2 Add-in Card Configuration:
>> +
>> +        CONFIG_0 CONFIG_1 CONFIG_2 CONFIG_3  Adapter Type / Host Interface   Port Config
>> +        GND      GND      GND      GND       SSD - SATA                       N/A
>> +        GND      NC       GND      GND       SSD - PCIe                       N/A
>> +        GND      GND      NC       GND       WWAN - PCIe                      0
>> +        GND      NC       NC       GND       WWAN - PCIe                      1
>> +        GND      GND      GND      NC        WWAN - PCIe, USB3.1 Gen1         0
>> +        GND      NC       GND      NC        WWAN - PCIe, USB3.1 Gen1         1
>> +        GND      GND      NC       NC        WWAN - PCIe, USB3.1 Gen1         2
>> +        GND      NC       NC       NC        WWAN - PCIe, USB3.1 Gen1         3
>> +        NC       GND      GND      GND       WWAN - SSIC                      0
>> +        NC       NC       GND      GND       WWAN - SSIC                      1
>> +        NC       GND      NC       GND       WWAN - SSIC                      2
>> +        NC       NC       NC       GND       WWAN - SSIC                      3
>> +        NC       GND      GND      NC        WWAN - PCIe                      2
>> +        NC       NC       GND      NC        WWAN - PCIe                      3
>> +        NC       GND      NC       NC        WWAN - PCIe, USB3.1 Gen1         vendor-defined
>> +        NC       NC       NC       NC        No Add-in Card present           N/A
>> +    minItems: 4
>> +    maxItems: 4
>> +
>> +  config-state:
>> +    $ref: /schemas/types.yaml#/definitions/uint32
>> +    description:
>> +      Fixed Adapter configuration for boards that do not sense the CONFIG_0..3
>> +      pins, given as the state number (0-14) of Table 3-18 of the PCI Express
>> +      M.2 Specification r4.2. It selects the Adapter type, the host interface
>> +      and, for WWAN Adapters, the Port Configuration used to interpret the
>> +      gpioN-gpios properties. Ignored if config-gpios is present. If neither
>> +      property is present, state 2 (WWAN - PCIe, Port Config_0) is assumed.
> Does state 2 follow from the spec? It sounds arbitrary; perhaps
> mandating either config-gpios or config-state via "required" would be
> clearer.
>
>> +    minimum: 0
>> +    maximum: 14
>> +    default: 2
>> +
>> +  clocks:
>> +    description: 32.768 KHz Suspend Clock (SUSCLK) input from the host system to
>> +      the M.2 card. Refer, PCI Express M.2 Specification r4.0, sec 3.1.12.1 for
>> +      more details.
>> +    maxItems: 1
>> +
>> +  ports:
>> +    $ref: /schemas/graph.yaml#/properties/ports
>> +    description: OF graph bindings modeling the interfaces exposed on the
>> +      connector. Several interfaces share the same connector pins and are
>> +      selected by the CONFIG_0..3 pins, so each port describes one group of
>> +      pins and its endpoints describe the mutually exclusive interfaces that
>> +      can be present on that group.
>> +
>> +    properties:
>> +      port@0:
>> +        $ref: /schemas/graph.yaml#/properties/port
>> +        description: |
>> +          Pins 41, 43, 47 and 49. The endpoint number selects the interface:
>> +            0 - PCIe lane 0
>> +            1 - SATA
>> +        patternProperties:
>> +          '^endpoint(@[0-9a-f]+)?$':
>> +            type: object
>> +            properties:
>> +              reg:
>> +                enum: [0, 1]
>> +
>> +      port@1:
>> +        $ref: /schemas/graph.yaml#/properties/port
>> +        description: |
>> +          Pins 29, 31, 35 and 37. The endpoint number selects the interface:
>> +            0 - USB3.1 Gen1
>> +            1 - SSIC
>> +            2 - PCIe lane 1
>> +        patternProperties:
>> +          '^endpoint(@[0-9a-f]+)?$':
>> +            type: object
>> +            properties:
>> +              reg:
>> +                enum: [0, 1, 2]
>> +
>> +      port@2:
>> +        $ref: /schemas/graph.yaml#/properties/port
>> +        description: USB 2.0 interface (pins 7 and 9)
>> +
>> +    anyOf:
>> +      - required:
>> +          - port@0
>> +      - required:
>> +          - port@1
> Can there be a USB 2.0-only host that provides neither port@0 nor port@1?
>
>> +patternProperties:
>> +  '^gpio([0-9]|1[01])-gpios$':
>> +    description: |
>> +      GPIO connected to the GPIO_<N> pin of the connector, where N is the
>> +      number in the property name. The function of these pins depends on the
>> +      Port Configuration selected by config-gpios or config-state (Table 3-15
>> +      of the PCI Express M.2 Specification r4.2, sec 3.2.13.3):
>> +
>> +        GPIO  Pin  Config_0     Config_1     Config_2     Config_3
>> +        0     40   GNSS_SCL     GNSS_SCL     SIM_DETECT2  IPC_0
>> +        1     42   GNSS_SDA     GNSS_SDA     UIM_DATA2    IPC_1
>> +        2     44   GNSS_IRQ     GNSS_IRQ     UIM_CLK2     IPC_2
>> +        3     46   SYSCLK       GNSS_0       UIM_RESET2   IPC_3
>> +        4     48   TX_BLANKING  GNSS_1       UIM_PWR2     IPC_4
>> +        5     20   AUDIO_0      AUDIO_0      RFU          AUDIO_0
>> +        6     22   AUDIO_1      AUDIO_1      RFU          AUDIO_1
>> +        7     24   AUDIO_2      AUDIO_2      RFU          IPC_5/AUDIO_2
>> +        8     28   AUDIO_3      AUDIO_3      PLA_S2#      IPC_6/AUDIO_3
>> +        9     10   LED_1#       LED_1#       LED_1#       DAS/DSS/IPC_7
>> +        10    26   W_DISABLE2#  W_DISABLE2#  W_DISABLE2#  HSIC_STROBE
>> +        11    23   WoWWAN#      WoWWAN#      WoWWAN#      HSIC_DATA
>> +
>> +      The IPC_0..7 functions of Port Config_3 are vendor defined, as are all
>> +      functions in CONFIG state 14.
>> +
>> +      On SSD Adapters (CONFIG states 0 and 1) the same pins are SMB_CLK
>> +      (GPIO_0), SMB_DATA (GPIO_1), ALERT# (GPIO_2), PLA_S2# (GPIO_8), and
>> +      LED_1# or, on SATA, DAS/DSS (GPIO_9).
>> +
>> +      Only list the pins that are wired to a host GPIO. Pins used as a bus
>> +      signal in the selected Port Configuration (I2C, I2S/SLIMbus, HSIC) are
>> +      not GPIOs and are not described by these properties.
> Should those bus signals be reflected in the binding though?
Yes, they should, and v3 will do that. The bus functions get their own
descriptions: HSIC is port@3 and audio is port@4 (endpoint 0 is I2S,  1 is
SLIMbus). The GNSS I2C is covered by i2c-parent, since it shares the pins with
the SMBus. GNSS_IRQ is gpio2-gpios.

The gpioN-gpios description will say where each bus function is described, so
it is clear that those pins are not GPIOs.

- Krishna Chaitanya.
>
> Best regards,
> Alexey

