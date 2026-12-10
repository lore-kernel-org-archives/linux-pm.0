Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908202;
	b=Tnq+TfVOveexYyZcDJ+YWsgsYpw0tN3QRuyE7B2Eb/2wmBPUeJ8ewrj0SOaVTcD4vD8Y
	 b1nPey2Gn3bIs1aninWXUxxKeP6ytrwJI/0aGO7fPpqYQdlXHcJJe3XKY126mippAnuT0
	 WrYSlQDtQbcf0g87g8UEyVEkdlN8weoKTRWXXyUiPaWxPePEQIWxqawb7EOUr0kFQYXj4
	 2DXOqQ636lvDvDw0jnBdXuDlliy6G9CJ4jTUscbKRG4bguGSb51gFs1ctpd8NvAtA9+qu
	 PEAzI5ezpzpM7ZlcjHjALOPvhE7gyl7+PViuwvl4iJXlUpHB2t6aaxwVCSekFh8Ya9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908202;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2KK0rxIncvrl6++xR8ixFbJS+kZEG+B2Mz3WaV7KBzs=;
	b=3d4HFIsW4R08qCDH3+nVPznf8ZZ5nNPpN/emO1LgmtMMz5Pguv3j3Amli2WwyAQMjWTz
	 dCt+jsZyHEkwk9qHan+e/EoUBNfDaGkF4h9SaTxF8agOJWqxr3BTpRIXjKaXhf/qSD2Ip
	 8FamKyJoVxDwXsr+ohDfvT3i8e+pG6Q0cAqfWiYM8hO3eE5oaMG8qQQH1bqZ9ata18oaP
	 Za7kOOxBbmrcJHR5FPwuPt9Raprdj1nzD2QZh2W9KrK8MpeZGPrJBlZA0QZT6HQOrxgxv
	 bqDMajRIV3lVTiQ3ESBU9wQes5DbWQf6Fyx7culWEJL0MOKiTUQGoIqqujJP02zorUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PchTKqoe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDDAB606A329;
	Thu, 10 Dec 2026 13:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDDAB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PchTKqoe
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8wDxh008777;
	Thu, 10 Dec 2026 13:09:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2KK0rxIncvrl6++xR8ixFbJS+kZEG+B2Mz3WaV7KBzs=; b=PchTKqoeC3zYjZLY
	EWGxbsKcBKXP8tMH1ZitknEBc3LIO7bOQQwmnfd5BNuEvla2zoCBvqhVHsQOCmQ0
	YmuNWjAON+cSFsV3XKiB5ZDKlGfWI6yw3IdP5k9aq2BDRWerXxzQTAvFJmMRUj3b
	OErgoKdCwlfu18aX8fAIDud0PnlMEMpdL2X1sxDCFPm09OYU6un9i2bMvHs8kQCC
	+IQhnMpwdKT16mmBLbRF2X+hs01MkA9+VmOO5cdeVQFeMIBojalbgYWB5kWP5wfI
	BIArpu7pDeewqDz9ctj/RqPO1oWiBxi+m0PTsTI1FDucKFuOhzAIdvM9oq6popxM
	4VRJeg==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg03pnp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:09:58 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD9POU2270115;
	Thu, 10 Dec 2026 13:09:55 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-kotarake-hyd.qualcomm.com [10.213.97.140])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BAD9sgf2270739
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:09:55 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 2389607)
	id 5CAB6B6A; Thu, 10 Dec 2026 18:30:24 +0530 (+0530)
Date: Thu, 10 Dec 2026 18:30:24 +0530
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org, raj.aryan@oss.qualcomm.com,
        kamal.wadhwa@oss.qualcomm.com, jishnu.prakash@oss.qualcomm.com
Subject: Re: [PATCH v2 1/3] dt-bindings: soc: qcom: pmic-glink: Document
 battmgr-interfaces property
Message-ID: <20261210130024.h5algsagmkg2y3ee@hu-kotarake-hyd.qualcomm.com>
References: <20261201-add_dc_in_support-v2-0-ce0714828365@oss.qualcomm.com>
 <20261201-add_dc_in_support-v2-1-ce0714828365@oss.qualcomm.com>
 <179630774680.127483.13867571938163965143.b4-reply@b4>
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
In-Reply-To: <179630774680.127483.13867571938163965143.b4-reply@b4>
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-GUID: fxPQrrk3IVf1-2XHU9g9ArWQUexo4014
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfX2FsQqbnkK6ZQ
 cd41rdF7QGrxWOqbdElr2TzFtHmJQLCHaacwksxKFYeJwg+neEG4J6tZlEj+4Q3FVCKYu504M9t
 Z05Nr30aibKQPViOG67ztA+jE2nQsnCpc0Oe9QHKxrIbfrdxwbv3CMou0watfkM/04Nfs6Ka0au
 IFyfAQFkErUvIr53KaITBUHhF6czQGMSUrt4sjKOrU23B+VjkMPY5XBzj6VNfUqYlsQQayqVyhS
 za7yCCg5mijlMw1tw54aADHAHt2QVINwyCxazwk1As5q0fQ1Vpwm0Hgn4rf5IHZrM5lQP5+Pr6G
 fuOWQ7YV/lOY0iNtv8YYzZAkks4CGtWaGWNC7tZXBKOsFR7Gj/o6kTtVN1aeOsG0LDQjEt+ftSd
 ojmvWHbBgPlM7na3LCIM2iQnFXHgh7mUdrhPVuGHHf4aATuufcRRGXveN636JmATJNlB/ssb2a0
 vL67gOS/dRxzMACvDPQ==
X-Proofpoint-ORIG-GUID: fxPQrrk3IVf1-2XHU9g9ArWQUexo4014
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfX72L5y/NvHalT
 ZF5x1DSL4/Di85YsyA+VCFwczfHvoAttYSQexDDtYbKA5DvmXuOdO23Y0mWc0Ub/N61r8aBG+bJ
 x8Euhy3OC22ZEqrs2PUf0n1eqd+fPMY=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1aa4a6 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=ixFUZ2hSkxWs-K4vMREA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1011 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100052

On Thu, Dec 03, 2026 at 03:22:26PM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-01 11:30 +0530, Rakesh Kota wrote:
> > Document the "qcom,battmgr-interfaces" device tree property for the
> > PMIC Glink battery manager node.
> > 
> > This optional string-list property names the power-supply interfaces
> > (ac, battery, usb, wireless) that are actually implemented on a given
> > board. The pmic-glink firmware is generic across qcs6490-rb3gen2-based
> > targets and exposes all four interfaces regardless of what hardware is
> 
> I don't understand reference to the board name. The board - RB3Gen2 -
> has FIXED hardware, thus interfaces are also FIXED.

You’re right - RB3Gen2 has a fixed set of power-supply interfaces in its hardware.
The property does not make those interfaces configurable on RB3Gen2,
it describes which interfaces are physically present. Customers using
RB3Gen2 as a reference design can update this string list in their Device Tree
if their own board design differs, so the driver only exposes the interfaces
implemented on their hardware.

> 
> > actually present, so boards need a way to describe their own
> > configuration. When the property is absent, all four interfaces are
> > registered, preserving existing behaviour.
> > 
> > This replaces the narrower "qcom,batteryless" property: a board with
> 
> There is no such property, so how can it be replaced with this?
> 
You’re right—there is no existing qcom,batteryless. I’ll correct this in the next patch series.

> > no battery and no wireless charging hardware, powered from a 12V DC
> > adapter, can now list only "ac" instead of relying on a MAINS-vs-BATTERY
> > boolean.
> > 
> > Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> > ---
> >  .../bindings/soc/qcom/qcom,pmic-glink.yaml          | 21 +++++++++++++++++++++
> >  1 file changed, 21 insertions(+)
> > 
> > diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
> > index 8ca057c4e3e6..4204df0fa4fc 100644
> > --- a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
> > +++ b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
> > @@ -80,6 +80,27 @@ properties:
> >        - const: charge_limit_end
> >        - const: charge_limit_delta
> >  
> > +  qcom,battmgr-interfaces:
> > +    $ref: /schemas/types.yaml#/definitions/string-array
> > +    minItems: 1
> > +    maxItems: 4
> > +    items:
> > +      enum:
> > +        - ac
> > +        - battery
> > +        - usb
> > +        - wireless
> 
> Don't we need something generic? How other devices handle missing power
> connectors?

Thanks. I agree that a generic solution would be preferable if there is
an existing binding for this use case.

In this case, the driver registers the power-supply interfaces independently
of whether the firmware reports the corresponding hardware as present.
On RB3Gen2, Batt_ID is hard-wired to ground through a 10 kΩ resistor,
so the firmware reports the battery interface and provides dummy battery values
for the Debug_Board configuration. This differs from Hamoa and Glymur,
where a debug-board DIP switch indicates the configuration.

The proposed Device Tree property lets the board describe which interfaces
the driver should register. This avoids exposing a battery supply—and creating
its associated thermal zone—when no battery is present, while preserving
the firmware’s behavior for the hardware.

I’m not aware of a generic property that controls registration of these
PMIC-GLINK power-supply interfaces. If there is an existing generic binding
for this purpose, I’d be happy to use it; otherwise, would a property
on the PMIC-GLINK node be acceptable ?

regards
Rakesh kota
> 
> Best regards,
> Krzysztof
> 
> -- 
> Krzysztof Kozlowski <krzk@kernel.org>
