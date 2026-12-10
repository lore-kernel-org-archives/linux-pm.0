Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.118
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796888503;
	b=K6lUb8msKnGB8Rd38VbCqmWqhl2bZD2808uQKti/b8tldCkgf8Kya/VHA54b3E2HfiAU
	 O58N45mq5CV39m83TYvAyUGH/0cyZwVfRXBn8hcAIReyuUVYD4m/zdJqsGJQzP8Ct+XMW
	 Cuw+tFlRtV08MU8861ACQKyFv3RfgjoXMbPeSzIwLWddA/7Icp5eIe+wE5UyzFPlMb2to
	 KzLpnSLm4H6SFzcJd10Y7YHXC8v9IpP+PZbmKaM9N2KwrfUqe8+L2ihURc8QirpOYcZym
	 9HK1eUb7I6DSolIdGfbo79GUTBGhj6fFshZ7kzdIR2tCVMaJTu3Zrib4jsbIrH27z0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888503;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:Authentication-Results-Original:
	 x-ms-traffictypediagnostic:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-CodeTwo-MessageID:
	 X-CodeTwoProcessed:X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=zSabe2SOxDt3doteSp/FR9c8VAvSaYJBX/rSKqZi2No=;
	b=dwrjx18+Xw/Ap3zPpFc1yp6niTRQAMLZAnl0tHVjZQIj+euwZF1cQjQDmcR7+Mk+8PYE
	 dh3gl5ouLIzvShT9iDtP6PVeAlcNzQw0mwPWRieg+OGth02KNRlePjHpKp0GFt+DZzGQE
	 19B4AAb4/MVt91vhy0jj4btEm3Nx0bvqase/dqFDCNRw5OUEMd1vonUprgnzsREPocz1z
	 iRpA1QEZcytRBENcDJ3VyiYjrKd0Gfa7ABk41M1uciEjWXfjW0s6K05WC1f1Oe8Vxce6n
	 b8UBCAewYkAHtDo871En3ESTbdVgz2iJQhbiZYlUY34oyAJhNspVbC3q6jY2B5gTTgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ginzinger.com;
	spf=pass smtp.mailfrom=ginzinger.com;
	dkim=pass header.d=ginzinger.com header.i=@ginzinger.com header.a=rsa-sha256 header.s=selector1 header.b=GIqWc1t1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.118
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11021118.outbound.protection.outlook.com [52.101.70.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A9A606A31A;
	Thu, 10 Dec 2026 07:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ginzinger.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ginzinger.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ginzinger.com header.i=@ginzinger.com header.a=rsa-sha256 header.s=selector1 header.b=GIqWc1t1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ld1vlU8RZZNx0z3WHEj38CrD1WhPdS8YIZXPzy0ejkhkD62lycNhZjHCk532TPLk9OdDUCrzXNAuLImO9HzJwKz94NNzVAPY/E+aJzxrGZQOsH4dp/KpZdwHsqqWuEDVFfHXJMfZ56mSJNzQdjqpKna7ks6qdjluMn26C5gotiYwJQN+yDlTYqciCUE/ZKbrx22Sowt+zXWILAGtaNPCzTEF13if6OwFKg0e0ub6mhc9SSyhAEU9x+1JIb8t6nbgjSle8JrKDGF94coZbV8sZwCIIBRvFaVL3c5tYJ801vjpl9CGD+9S75YvG64/MjEwhbd38hB6JZuPTumYDy1E4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zSabe2SOxDt3doteSp/FR9c8VAvSaYJBX/rSKqZi2No=;
 b=tMuX8oGwYPZhcxww8/e/pvfg2ikfj/I8+YgpclS/WMh4KvNxZEKsoaL7b8dNXKepoucxB3X+41q8vCRJrwWkRWiUt2FQHe54Qk5Rqa7n/mZW+fg069C2q9ePQhQT5BP1Lss4EIrNbK1XD7Jazg+B58yVBhw0l0K4o1GeJ9Z0PYkRwmWwdgZtjFuRU97q9UIX0tHmAH8SsIQSE0iqPdgpRHa18Rb2u89CW8LXu3aWF+wOliC+mSavW1Ev5VTi2Kn/P+XFr656+Z9JR2VV4MAYp1GLssJtPZ8M3P/BJlvq2QGXBHO2nx27czkXMWBDtdKd7iZCSxB+oJGhoEng8oOjfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 20.93.157.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ginzinger.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=ginzinger.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ginzinger.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zSabe2SOxDt3doteSp/FR9c8VAvSaYJBX/rSKqZi2No=;
 b=GIqWc1t1R7rUeBIdaPTf3hIHtE5yDZPntaAFja3Njg9pSh/PRLNc+27vcwe1CCwjnKzeGkSNjKCDwTQ3M7j047Q7kXLnMesf6pNbXRhQwKJRzJiouB06YwMA21laVCrBrZfJkQ4YIhOTYSxhCnyDXAkEMRVxRDy3g5iYzNxCFhgRXE8ThrOubnMw0zIBM9xRVrOqxWfsuWI6Fdv+k7dOaBsINi9MUaUY2ZSqiisHWZvCM2wBSGtPhdB78GcEJIpz2WDcjTAf+u18YGDFwnwbB2ikxqRP79Z2bkq7yevp+StWxejY/+C/1ao7hzKBU73lkyVAWLVIi0+WZkdJMhLP4g==
Received: from DUZPR01CA0200.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b6::10) by PA2PR06MB9658.eurprd06.prod.outlook.com
 (2603:10a6:102:41f::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 07:41:36 +0000
Received: from DU2PEPF00028CFE.eurprd03.prod.outlook.com
 (2603:10a6:10:4b6:cafe::71) by DUZPR01CA0200.outlook.office365.com
 (2603:10a6:10:4b6::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 07:41:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 20.93.157.195) smtp.mailfrom=ginzinger.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ginzinger.com;
Received-SPF: Pass (protection.outlook.com: domain of ginzinger.com designates
 20.93.157.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.93.157.195; helo=westeu11-emailsignatures-cloud.codetwo.com;
 pr=C
Received: from westeu11-emailsignatures-cloud.codetwo.com (20.93.157.195) by
 DU2PEPF00028CFE.mail.protection.outlook.com (10.167.242.182) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 07:41:35 +0000
Received: from AM0PR07CU002.outbound.protection.outlook.com (40.93.65.68) by westeu11-emailsignatures-cloud.codetwo.com with CodeTwo SMTP Server (TLS12) via SMTP; Thu, 10 Dec 2026 07:41:35 +0000
Received: from VI1PR06MB5549.eurprd06.prod.outlook.com (2603:10a6:803:d6::26)
 by FR8PR06MB10552.eurprd06.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 07:41:33 +0000
Received: from VI1PR06MB5549.eurprd06.prod.outlook.com
 ([fe80::2c95:365d:522:dd25]) by VI1PR06MB5549.eurprd06.prod.outlook.com
 ([fe80::2c95:365d:522:dd25%6]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:41:33 +0000
From: Kepplinger-Novakovic Martin <Martin.Kepplinger-Novakovic@ginzinger.com>
To: Mark Brown <broonie@kernel.org>
CC: "lgirdwood@gmail.com" <lgirdwood@gmail.com>, "robh@kernel.org"
	<robh@kernel.org>, "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
	"conor+dt@kernel.org" <conor+dt@kernel.org>, "yibin.gong@nxp.com"
	<yibin.gong@nxp.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-pm@vger.kernel.org"
	<linux-pm@vger.kernel.org>
Subject: Re: [PATCH 2/2] regulator: pca9450: Make i2c-reset a warm reset
 optionally
Thread-Index: AQHdgzW5arbt2CW0PEW9qj1qhOlCUbdNB8UAgAjljwA=
Date: Thu, 10 Dec 2026 07:41:33 +0000
Message-ID: <f21bbed67c5c70e8396519e03a81a2912a408fdd.camel@ginzinger.com>
References: <20261203145051.489939-1-martin.kepplinger-novakovic@ginzinger.com>
	 <20261203145051.489939-2-martin.kepplinger-novakovic@ginzinger.com>
	 <179639939040.164407.13117646506938635829.b4-review@b4>
In-Reply-To: <179639939040.164407.13117646506938635829.b4-review@b4>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=ginzinger.com;
x-ms-traffictypediagnostic:
	VI1PR06MB5549:EE_|FR8PR06MB10552:EE_|DU2PEPF00028CFE:EE_|PA2PR06MB9658:EE_
client-request-id: 8e282676-79df-4e86-ae9c-472820c4fb3e
request-id: 46af01c4-77c5-48b6-0509-08df56910334
X-MS-Office365-Filtering-Correlation-Id: d108b9b0-24bd-4033-7766-08df569104d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|4143699003|11063799006|261009223027099003|22082099003|38070700021|18002099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 6snhyEiCMQv7Hd0s532EmlDR+vgRWEDHfIWo3x/L36Bfp7tus321d95z14WE/9c8DDRbPwfBKV5FYxUgOfb7XejF2WAjeZnDNnYKV4GF6K/uP5Fp8ybeK3YXl5wH3ZwzbMcjEWqMxj0Nd7LMcgzQVBvZvo70qzyc0M97A+vX3ynWD9IjbegxHc0WYQNsQpi72RVn0jCkefaPY44NtYB2DuwLU05GkauW0rwVCDBT3NlTPMDGsMLczZ6XShBhOwxoERo2/GcG6GEfxCB8uvFLke3k4FgWvUuUdm71ek2JhlUlw3OsPWBGS2qg27djCf78J/CVqrP4WisyUoXYcrZwFfE52TpHcTqZl9ZcjaxremWbQL0l6d82tRcSXuHKd6mQpMqkaPICA9jt1wvnKuHkB12CALPZey81Xoq8DdDPIuOozRLIca/IZxZMHjh26nwv/lIsUwR3ufrekVD1mvFsn8TRn1/WZPl8/GSo3Jsy9IEBDAAMlKQyKgHvcszuxZ4K64zSOih0hZZ2QFgAuLxiE+7+mmTuMj7sNCpam3uv35xsGOqJdS8m8wSGnnp9rmnYZMVUiyFKI49iZOa2IHDwU102vXK5vCTRS0kZz9DKoO/SYUkZb1c3XEpREvrhZ/fjZRoi2jdIeM3PyMdie7kbG0Gqb3Rmdx/A3TpOZ94Y/bs=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(4143699003)(11063799006)(261009223027099003)(22082099003)(38070700021)(18002099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
Content-Type: text/plain; charset="utf-8"
Content-ID: <A341B2007A72724C85240F46F032F47A@eurprd06.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: j+GudW4T9V2DtAEPgH9SZO9u+iYEt8NbOPjgeVkiH0de71DCUz98HAqCIZy5izgVdwAx+Db5yahsOh7smdFGJLUiC5//mncX6uKe7TTydt2W/opzUPhYOygIGKRD+Y9mgaD328bxQvyy+aej4wvux5TgU+6d/upVU0tGBQgxmW5qFSGf8TrGI0YEQgjQIXLWUQXNOGH9U1mQK5LQanZ87ND+Pwtql0C0X7xIx0d3a38p9nXEL0NyPXWIble519ytO9K9MVrxR1NQ17V4UTlndfRgFil94bPO6CxF7yDw2/+JdC71O8XY1+4+0NNguMIZK5uQspx/F5V1hk3JSfa5ZQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FR8PR06MB10552
X-CodeTwo-MessageID: 19914e9d-97d5-4fcd-939c-c515644e59a7.20261210074135@westeu11-emailsignatures-cloud.codetwo.com
X-CodeTwoProcessed: true
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DU2PEPF00028CFE.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	46af01c4-77c5-48b6-0509-08df56910334
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|14060799003|82310400026|36860700016|376014|35042699022|1800799024|23010399003|11063799006|56012099006|4143699003|261009223027099003|13003099007|22082099003|18002099003|261026140227099003|261026121527099003|261022105027099003|10067099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	KKGekxLIrZtkSV9moXqymDIFlij/pqu4CYmHziW6qM05yt8FYSORtZVjRnev0gR4dVyxWpD/M2SoEB7Bz/8jjRmTSnmujFLyurn32VerR8/6e5/jwGKOTH7BgXtOqp1JsFwoAsX/6gVxchpkKyhpuq2POJPiZF6/1U/jGjnrAHCOV+2UpCO1pEUov9ejlQpBFSTD7t+JHF6pdyF77Xe6FY8u2tZJ30PFclmhDkD51EdQn4uf2SD4LcIEK1k2iUxPcvywxHGotBFa5nYgHC77DgKRbuY6quijEF8dA6sfF23Df1lJvc6lPw107utdr+f6DLBKeHBqNaIEyBk2J9ZmliC417tTWYE1TVl9SNqbxuDazbu90NIC2BtD2HFr42C6mM7iYk1cWCk8iHW0fuo0c4Qcl8Aa5ml5smNyCEu6CBOaB9+GRfbtxgrB1bMg6YzF0cQxr+kQPr0yV+0rVt4u9+tSPzRmydxrBMs6Mw9aCh3oSE5u97PdpNdVdreWeDPxeXW9+EXnwV4MBxgjWPP4zYLoxUeGuF0MyYstU0m8esdlSaBB2U6LCtUij/KACB0JrEOO5NB5+levnQD6qHH0eeiH4MRNq+go0gdYzV4YHii8/cruoWLnsTru80f8DmXEJEntjMLLL+QCRuI1Xom3rA==
X-Forefront-Antispam-Report:
	CIP:20.93.157.195;CTRY:NL;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:westeu11-emailsignatures-cloud.codetwo.com;PTR:westeu11-emailsignatures-cloud.codetwo.com;CAT:NONE;SFS:(13230040)(14060799003)(82310400026)(36860700016)(376014)(35042699022)(1800799024)(23010399003)(11063799006)(56012099006)(4143699003)(261009223027099003)(13003099007)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261022105027099003)(10067099003)(261028144727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	hXRfK3AeD7G2P+XfGvKzM/7J/7uaTh+DdZR0C5nNBuncyZFev7XFA6E1PqGG2Ybp8YQEG+uMphq57OGpYd3ikv7DQRdcoP9jNMzizSyQhGktn77MUtIaHMsTNY5zNYTHjKRiUU5AcppfEaHSL94MbhnrWzv5P61jzIvQmp+xEIsI16Zo0AO8yhc2fQRWLLEI3W4rGUG79MV9+GQSYAyRDzAGJVN6xn5v4SzIl/rARwm7LbWFBCZrt+r5f6/CUwRVx8EL5+L/ycTlXcqHO2yk5vjqAYvOR3Yk33s5mXw6oeqUahtJodnT2on+samKZzeo5j67KDK98iFkpaKj7iWzK1qRXcj7HzaX+skryZJX32+7jfRC1fbPoyiTQUmM3yghUXHx3ux2jPVQY9B8GRBiKPrivAihv5OlhEqXsC4Wl+nMnpmuieo+iX566bgUWCn7
X-OriginatorOrg: ginzinger.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:41:35.9541
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d108b9b0-24bd-4033-7766-08df569104d5
X-MS-Exchange-CrossTenant-Id: 198354b3-f56d-4ad5-b1e4-7eb8b115ed44
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=198354b3-f56d-4ad5-b1e4-7eb8b115ed44;Ip=[20.93.157.195];Helo=[westeu11-emailsignatures-cloud.codetwo.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028CFE.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR06MB9658

QW0gRnJlaXRhZywgZGVtIDA0LjEyLjIwMjYgdW0gMTU6NDkgKzAwMDAgc2NocmllYiBNYXJrIEJy
b3duOgo+ID4gV2hlbiByZXNldHRpbmcgdmlhIGkyYy1yZXNldCBwaW4sIHRoZSBwY2E5NDUwIGRv
ZXMgYSBjb2xkIHJlc2V0IGJ5IGRlZmF1bHQKPiA+ICgiUG93ZXIgcmVjeWNsZSBhbGwgcmVndWxh
dG9ycyBleGNlcHQgTERPMSwgTERPMiBhbmQgQ0xLXzMyS19PVVQiKS4gQWRkCj4gPiBzdXBwb3J0
IGZvciBkb2luZyBXYXJtIFJlc2V0ICgiVG9nZ2xlIFBPUl9CIGZvciAyMCBtcyIpIGluc3RlYWQg
aWYgbmVlZGVkLgo+IAo+ID4gKwlpZiAob2ZfcHJvcGVydHlfcmVhZF9ib29sKGkyYy0+ZGV2Lm9m
X25vZGUsICJueHAsaTJjLXdhcm0tcmVzZXQiKSkKPiA+ICsJCXBjYTk0NTAtPnN3X3Jlc2V0X2Nt
ZCA9IFNXX1JTVF9XQVJNX0NPTU1BTkQ7Cj4gPiArCWVsc2UKPiA+ICsJCXBjYTk0NTAtPnN3X3Jl
c2V0X2NtZCA9IFNXX1JTVF9DT01NQU5EOwo+ID4gKwo+IAo+IFRoaXMgaXMgc2VsZWN0aW5nIGJh
c2VkIG9uIGEgRFQgcHJvcGVydHkgYnV0IHdlIGhhdmUKPiAvc3lzL2tlcm5lbC9yZWJvb3QvbW9k
ZSB3aGljaCBzaG93cyB1cCBpbiBzeXNfb2ZmX2RhdGEgYXMgbW9kZSB3aGljaCBpcwo+IGludGVu
ZGVkIHRvIGFsbG93IHRoZSB1c2VyIHRvIGNob29zZSBhIHdhcm0gb3IgY29sZCByZWJvb3QgYXQg
cnVudGltZS4KPiBXZSBzaG91bGQgcGF5IGF0dGVudGlvbiB0byB0aGF0IGluc3RlYWQgb2YgYWRk
aW5nIGEgRFQgcHJvcGVydHksIGlmIHdlCj4gaGF2ZSBzb21ldGhpbmcgaW4gRFQgaXQgc2hvdWxk
IGJlIHNwZWNpZnlpbmcgYSBkZWZhdWx0IG9yIGZsYWdnaW5nIGFuCj4gaXNzdWUgdGhhdCBzb21l
IG9mIHRoZSBtb2RlcyBkb24ndCB3b3JrIGFuZCBzaG91bGRuJ3QgYmUgdHJpZWQuCgpUaGFua3Mg
Zm9yIGV4cGxhaW5pbmchIEluIGNhc2UgdGhlIGVtYWlscyBhcmUgbm90IGF1dG9tYXRpY2FsbHkg
ImxpbmtlZCIsCnRoaXMgaXMgdjIgdGhhdCBzaW1wbHkgdXNlcyBSRUJPT1RfV0FSTSBpbiB0aGUg
aGFuZGxlcjoKaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgtcG0vMjAyNjEyMTAwNzM2MTcu
MTAxNjM4NC0xLW1hcnRpbi5rZXBwbGluZ2VyLW5vdmFrb3ZpY0BnaW56aW5nZXIuY29tL1QvI3UK
CiAgICAgICAgICAgICAgICAgICAgICAgICAgIG1hcnRpbgo=
