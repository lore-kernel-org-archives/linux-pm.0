Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541830;
	b=fCzA0eK8uXkQNnPHsoZv4vtCAlwciTS9TVmQlJbKWBumvWCEbB7NqI48wMcJIlsOBpJu
	 bLb5b5pif2RPKjivDkkfcb50oXkCl+plUw5MXOvqhykf5JHSU69wu55EHn+RN/1ykG/Z8
	 d+A7yn6u/lEqfaHzAah2oxmvl5IAj/CQBMTLxWYdAewUssPvT0T8X5Ghr8pKNJK9Cu7wh
	 n8yUa2vHoeH5SgG14WrdXn5ENH1HEJdZgCy23xVe5M9NK7bLuGMMXAVifkgJZE7lE7m8r
	 Jjm78Gk4UU5fXZ/qY4wmcB4Z/YmubwZiLg/afM5Cq5ijlwANRvlnls8bBIwpLzkKX3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541830;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YMstt16c7juJYNr2EX/B3HNDfeXWgzw6+hZTy25SxQY=;
	b=V1PLHl7qtjpUGTe4N/LVqXjzLZnMbMtIGkWzZ6j9VJnNiYTu5fAriVLPjr1fwjp4IZDL
	 46yV2XGRE2kIKtHvkLkDXJ/9DN42IEAIEsfuFfOfQ8+EUb/WQkr5rqly+9nMJ3Edfj27C
	 qs5VM9447oI3xUFTWwhUvzKC5w+SbzFK3BjLSwt4A4kbm40438iTY+poH6fFdXJLk3rUU
	 n/GWTLmnJlf4k5JFfNL7muw8fR5xUZIYj0MW7Oa5tY8cijmf459NoN8wSWzJppWdYOxk/
	 BtcqQviG0U+30tSBzSYHH1c1T0zjS1/26VSMD2c5AWL7OJNpvKraJZv7nuXP1SGRHjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QXjY8gej;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AFB606A330;
	Tue, 29 Dec 2026 10:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14AFB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QXjY8gej
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kZEi2405466;
	Tue, 29 Dec 2026 10:57:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YMstt16c7juJYNr2EX/B3HNDfeXWgzw6+hZTy25SxQY=; b=QXjY8gejLpJ8SwnF
	g3U/nkHPaRyrb+VX05/2lAVd5JzByb7VV2kWsGPnlOIWM5C6/F5em7sP87yVjovy
	VtfylUQi1N16PkeORUKw5lRc/2qL6JdmWWBb01fardZRRap0FfLof9ccC3Wd5QGL
	0PX8vt6riqlAZWDWA1IUGq28qXgF4UlzyhT9wKweCd7IR4GhKTQvQODB/ZbKFIoR
	pGO7IfVv9g019VH4K9smiWUlW4ofeIp7/dQ6m4tmRkvYzKxgi3UfCfPRlCPZpy4f
	q8bWYgEfFKylvKcG3Jbl6k7jn23RpyIGZIW3PKS1B2ULjVwaE9QlZZEySphAhM69
	8vtqbQ==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qj2yw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 29 Dec 2026 10:57:07 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTAv4QH146675;
	Tue, 29 Dec 2026 10:57:04 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-kotarake-hyd.qualcomm.com [10.213.97.140])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BTAv4q5146667
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 29 Dec 2026 10:57:04 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 2389607)
	id 5DD4CB6A; Tue, 29 Dec 2026 16:27:04 +0530 (+0530)
Date: Tue, 29 Dec 2026 16:27:04 +0530
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org, raj.aryan@oss.qualcomm.com,
        kamal.wadhwa@oss.qualcomm.com, jishnu.prakash@oss.qualcomm.com,
        rakesh.kota@oss.qualcomm.com
Subject: Re: [PATCH v2 1/3] dt-bindings: soc: qcom: pmic-glink: Document
 battmgr-interfaces property
Message-ID: <20261229105704.gctd55who7254ica@hu-kotarake-hyd.qualcomm.com>
References: <20261201-add_dc_in_support-v2-0-ce0714828365@oss.qualcomm.com>
 <20261201-add_dc_in_support-v2-1-ce0714828365@oss.qualcomm.com>
 <179630774680.127483.13867571938163965143.b4-reply@b4>
 <20261210130024.h5algsagmkg2y3ee@hu-kotarake-hyd.qualcomm.com>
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
In-Reply-To: <20261210130024.h5algsagmkg2y3ee@hu-kotarake-hyd.qualcomm.com>
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b339203 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=E_C2QRdf8xHOcOJCCe4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: nrmTv_QbxQjqn-LvFFV2_n7IIqH5geoc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0MyBTYWx0ZWRfX/R1elgDa5zkF
 s3YC9Ny5hWMiq3qRuY3YvON16af4ZCCPEm6s37TuzO1jpbagQGkXOeRBzUW3YhD2xZIBoTU1irk
 E2VJBgjsi6HqF1qkzJlXYT3z/3C22WEiEnIULcy8xOLv4X3hQM1jXtpSlkst4Ev/I/zkUzZZK4A
 gTP0LmrroEL12JX9ODZ+L5fAfcUc2KaPa56MqrCwqR2VhuoLsAQXRQIUByAHYy4QXqv4ArH/pKs
 v4TVxRFmDgQ6kxnDQWXsmfrCQp4hWfT50Nc93NsMfEiecwCkilMD1cnt+kPnvJxdkQRqyn6vFaD
 UlsmHHK5nwbtkvHq0GOzTAMmAyloCG+GUmMwu2WF1HDU80fccODGDwkn2h0KBxrVr+9EQ1VeD5g
 dCK1mGiPmvwS0VjLwcpXN5Jc7/il1Inv4wf79KO0gmWTsMJqjIxUSNFJNZjUX0Uc5kf/QnAhSqv
 EniZR3qO/RwfcCOdMQQ==
X-Proofpoint-GUID: nrmTv_QbxQjqn-LvFFV2_n7IIqH5geoc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0MyBTYWx0ZWRfXzlrId6I22eIX
 mUUz4qTpIFdgprECRu3DZQk4IbLqcOp+iwBJXiDLyAh3AU19JSk2xm3J7pXHdgmVIdqAV6z+fjd
 GhIwo99hak3drjdAUwBRMxCQLs18mjw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290043

On Thu, Dec 10, 2026 at 06:30:24PM +0530, Rakesh Kota wrote:
> On Thu, Dec 03, 2026 at 03:22:26PM +0100, Krzysztof Kozlowski wrote:
> > On 2026-12-01 11:30 +0530, Rakesh Kota wrote:
> > > Document the "qcom,battmgr-interfaces" device tree property for the
> > > PMIC Glink battery manager node.
> > > 
> > > This optional string-list property names the power-supply interfaces
> > > (ac, battery, usb, wireless) that are actually implemented on a given
> > > board. The pmic-glink firmware is generic across qcs6490-rb3gen2-based
> > > targets and exposes all four interfaces regardless of what hardware is
> > 
> > I don't understand reference to the board name. The board - RB3Gen2 -
> > has FIXED hardware, thus interfaces are also FIXED.
> 
> You’re right - RB3Gen2 has a fixed set of power-supply interfaces in its hardware.
> The property does not make those interfaces configurable on RB3Gen2,
> it describes which interfaces are physically present. Customers using
> RB3Gen2 as a reference design can update this string list in their Device Tree
> if their own board design differs, so the driver only exposes the interfaces
> implemented on their hardware.
> 
> > 
> > > actually present, so boards need a way to describe their own
> > > configuration. When the property is absent, all four interfaces are
> > > registered, preserving existing behaviour.
> > > 
> > > This replaces the narrower "qcom,batteryless" property: a board with
> > 
> > There is no such property, so how can it be replaced with this?
> > 
> You’re right—there is no existing qcom,batteryless. I’ll correct this in the next patch series.
> 
> > > no battery and no wireless charging hardware, powered from a 12V DC
> > > adapter, can now list only "ac" instead of relying on a MAINS-vs-BATTERY
> > > boolean.
> > > 
> > > Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> > > ---
> > >  .../bindings/soc/qcom/qcom,pmic-glink.yaml          | 21 +++++++++++++++++++++
> > >  1 file changed, 21 insertions(+)
> > > 
> > > diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
> > > index 8ca057c4e3e6..4204df0fa4fc 100644
> > > --- a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
> > > +++ b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
> > > @@ -80,6 +80,27 @@ properties:
> > >        - const: charge_limit_end
> > >        - const: charge_limit_delta
> > >  
> > > +  qcom,battmgr-interfaces:
> > > +    $ref: /schemas/types.yaml#/definitions/string-array
> > > +    minItems: 1
> > > +    maxItems: 4
> > > +    items:
> > > +      enum:
> > > +        - ac
> > > +        - battery
> > > +        - usb
> > > +        - wireless
> > 
> > Don't we need something generic? How other devices handle missing power
> > connectors?
> 
> Thanks. I agree that a generic solution would be preferable if there is
> an existing binding for this use case.
> 
> In this case, the driver registers the power-supply interfaces independently
> of whether the firmware reports the corresponding hardware as present.
> On RB3Gen2, Batt_ID is hard-wired to ground through a 10 kΩ resistor,
> so the firmware reports the battery interface and provides dummy battery values
> for the Debug_Board configuration. This differs from Hamoa and Glymur,
> where a debug-board DIP switch indicates the configuration.
> 
> The proposed Device Tree property lets the board describe which interfaces
> the driver should register. This avoids exposing a battery supply—and creating
> its associated thermal zone—when no battery is present, while preserving
> the firmware’s behavior for the hardware.
> 
> I’m not aware of a generic property that controls registration of these
> PMIC-GLINK power-supply interfaces. If there is an existing generic binding
> for this purpose, I’d be happy to use it; otherwise, would a property
> on the PMIC-GLINK node be acceptable ?

A gentle reminder: Could you please advise whether a generic property exists
to control registration of these PMIC-GLINK power-supply interfaces, or whether
qcom,battmgr-interfaces would be acceptable?

regards
Rakesh kota
>
> regards
> Rakesh kota
> > 
> > Best regards,
> > Krzysztof
> > 
> > -- 
> > Krzysztof Kozlowski <krzk@kernel.org>
