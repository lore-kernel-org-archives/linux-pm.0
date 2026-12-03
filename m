Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.85
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796309476;
	b=LkbMSQr8Fq5Olp+3HHyfvfYWm5EL7YFGddiBq+Q7qo4c4muhiY3BRKnieyqHaiUPlUKP
	 l4gHGHIZgMt5VqzBrkz8EToZxsRS8dL/6l0lXAmklZvk68980eTcpNOcB+RgDrzkLCxLA
	 fUU2rtmaINZWS8NRMPUx9zd5C5zPHs1I0p/Fxkf8KGRg2iVwsSwaRqcPXGSZRZSiRNWXp
	 WVTt+es8zuJy4UyyoNBZW0/z2l2fqIJwoP48T1/kCRYfgQHtHCNnbxZ4H++aH8ALZSJU0
	 FmmwWcwa+xAlwhcGQeXIczj+zm4sCX2ru8JHCr8i9xjcN0J5RhvsGoib9GiEp17PTZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309476;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Authentication-Results-Original:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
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
	bh=CB4l3Yw2GpLIqjWkeVQlfUkDyRgI2jr2KpjbPex7kIk=;
	b=pCTG8vn4A9Pw59LpqYzAQi7vPBcl/Siz3oGLdbLQqRvJEU3x0fPRv/upsRwMkfNriP5J
	 j6mcW/8/uDadiYn7h/nCNC7RHBlAxpNgYIZB4mTooZBYCbuOgeI3z3ojvSqwW5kXF72ow
	 A5zPq3fG6+pwtqLFHSPf0rER5CMnp/lOswKf70I4ZH637x5BCU3UHcXup2bqgYR4tsNPw
	 ONcrO1PDtOH6nkMFQ99WNZ+ZnZ4UIJqdYyObeRw3z0WwIYddTf6IQq4rzxm3573SluPCO
	 DxAo7G2JEztiDDlr9rXSHqsdIkAE6mEKkqD/teUGrNz0/x033AzHG3X6r/Wubl4VPLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ginzinger.com;
	spf=pass smtp.mailfrom=ginzinger.com;
	dkim=pass header.d=ginzinger.com header.i=@ginzinger.com header.a=rsa-sha256 header.s=selector1 header.b=lfmLQxqU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.85
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023085.outbound.protection.outlook.com [52.101.83.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C630606A32C;
	Thu,  3 Dec 2026 14:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C630606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ginzinger.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ginzinger.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ginzinger.com header.i=@ginzinger.com header.a=rsa-sha256 header.s=selector1 header.b=lfmLQxqU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dBIMg0laxRanbahzjb/kMFYTNFRSPRx1cUPjyF3DYyFXaqmw/5YY6ca32glw2yaBRPSLZDasJJ32X/A4cU0iEVd2/9IBHjVpbxSxR1XapuQr4riGaTn0Ip/AjYxqCmeuuPIsoGYM7cYQqCpLbi7WhyEBbDywFr0v5YYjFHlAPZa/7FPMoWwwgbPc4fn22R1RhkDpQ79ppQAw2SGb1OgNWB0r2iLcukTbbErorSm2jAg99syqsK6czROwvqyq4cWCIVk6yYd1ox7ebDJvKK91DjZczbEWzHY0laxiQAx87RvsIUq279+cqlvLpKDAJzhJMa3PoRaWbzpMhx5+tsrzDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CB4l3Yw2GpLIqjWkeVQlfUkDyRgI2jr2KpjbPex7kIk=;
 b=vGYoKGj/890+3SerS/fR06bKVK5MNA6/S13YOH7xVpgFucTMWzUFfoX3NU0wj4gv9JIeOvK1S1Q7M+IgHiwBL8jwXDU7+3Xizk4YK//eugTrOhTYOYvRqSOH8KOrwSmvxzZt13SeuMq8dW/ucRIGgOiWXu2tYCbmoYHlDjxg4L2Fr9JflCKm07TV07e01wYj/rV/GVKCeIO8a8D+YchQjNTZr4UQwwVd8vxxgTYvI+6dzNHwLEXxOt9VBLdtxtodIFc3U40KmSNSZ2LRNTdwPuQR1WPMocuZ1A3TV3g/dgBJ4x7r9HMVqp60Y0ASCJvMPkmlcMSvpBDX+TAURlOSag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 20.93.157.195) smtp.rcpttodomain=gmail.com smtp.mailfrom=ginzinger.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=ginzinger.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ginzinger.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CB4l3Yw2GpLIqjWkeVQlfUkDyRgI2jr2KpjbPex7kIk=;
 b=lfmLQxqUKDgHO1ohof3ZFrzHc051T0KhhPS4MEKuQH7DkJFNpz4Q4AaE0qHT9ww7mbFZ69Nf1FC7WIL/ixZG60G0bAxFDXicWoqXQAOhlmZYpvbRq7bl1krmCGXTfAgqRHnILiCPg5J188umYWapTq7wDPO5dPnRib38UR7gJ3CzpwLXuHGTkjd7JLRL7zTls07n1XD/+xeVWKQ64Ppt5xwxb58vjQhU1vxsaBjnMhrSLuo69adWnIqA3GAQ5LBKW0kCfqg5ZiSxaKfSjPDlXzF1F9rF77V92CeoJA2pyS8eMMqlAkxAHEdpbbFoJwpRpKk19RoBLlDvPTSZqUFjqQ==
Received: from LO6P123CA0030.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:313::10)
 by PA4PR06MB7293.eurprd06.prod.outlook.com (2603:10a6:102:fe::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 14:51:09 +0000
Received: from MAD0EPF000008C3.eurprd05.prod.outlook.com
 (2603:10a6:600:313:cafe::49) by LO6P123CA0030.outlook.office365.com
 (2603:10a6:600:313::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 14:51:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 20.93.157.195) smtp.mailfrom=ginzinger.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ginzinger.com;
Received-SPF: Pass (protection.outlook.com: domain of ginzinger.com designates
 20.93.157.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.93.157.195; helo=westeu11-emailsignatures-cloud.codetwo.com;
 pr=C
Received: from westeu11-emailsignatures-cloud.codetwo.com (20.93.157.195) by
 MAD0EPF000008C3.mail.protection.outlook.com (10.167.241.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Thu, 3 Dec 2026 14:51:09 +0000
Received: from GV1PR07CU001.outbound.protection.outlook.com (40.93.214.98) by westeu11-emailsignatures-cloud.codetwo.com with CodeTwo SMTP Server (TLS12) via SMTP; Thu, 03 Dec 2026 14:51:08 +0000
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=ginzinger.com;
Received: from VI1PR06MB5549.eurprd06.prod.outlook.com (2603:10a6:803:d6::26)
 by AS5PR06MB10127.eurprd06.prod.outlook.com (2603:10a6:20b:6ca::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 14:51:05 +0000
Received: from VI1PR06MB5549.eurprd06.prod.outlook.com
 ([fe80::2c95:365d:522:dd25]) by VI1PR06MB5549.eurprd06.prod.outlook.com
 ([fe80::2c95:365d:522:dd25%6]) with mapi id 15.21.0662.012; Thu, 3 Dec 2026
 14:51:05 +0000
From: Martin Kepplinger-Novakovic <martin.kepplinger-novakovic@ginzinger.com>
To: lgirdwood@gmail.com,
	broonie@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	yibin.gong@nxp.com
CC: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: regulator: pca9450: add warm reset for
 i2c-reset pin
Date: Thu, 3 Dec 2026 15:50:50 +0100
Message-ID: <20261203145051.489939-1-martin.kepplinger-novakovic@ginzinger.com>
X-Mailer: git-send-email 2.47.3
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: VI5PEPF00000931.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::82b) To VI1PR06MB5549.eurprd06.prod.outlook.com
 (2603:10a6:803:d6::26)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	VI1PR06MB5549:EE_|AS5PR06MB10127:EE_|MAD0EPF000008C3:EE_|PA4PR06MB7293:EE_
X-MS-Office365-Filtering-Correlation-Id: 70b4f36f-dfb6-4eb5-188e-08df514cde1d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|1800799024|376014|52116014|23010399003|38350700014|261021121427099003|56012099006|10067099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info-Original:
 dJxJ2ABdZL4ZDg4loh0gmfwZiUzLc1T08M6zpqmNWLcXIdJ0/L8EmHdB0Y9S44Kr4WH3mEc8nSSGiIzCPXng9i/U3n28SlxLoZQbjay0yXl2vId14ZqdQKd1nsqs4uEkAAWJS09OhIai9v3VCst31Vq9IvVDCGcUHLdS8twuKAG/ZTeLjp6MXRqwN0ZMsbexuNWgBldwQLiKoBi0C51+riVstXoRj6NQ59ywxsdNVdvQHcpwFGM46Z7o7wnck7I7f/SQ1NmOHX9uDxnOEBWfm90imM7AsO0r+EzJKnKrl2a39ESbNr1IOQakYAi9ONo+RPmIaAuP964mbOwdPqv9ezVCgnXSi4P8CrYjcPz3enPp+bGiPhN31/jyHhuEHDcWKb9jIh+epvII5t/L7MBbmfpY3f3StejP5kQzzXUwrHbx8eK6ULcXQxGkQogwZcbqQvqv+HwdfZQrRQXAqAIQrj0z0e6lHiayD0SbbOPonJqARbC2pMfiUhQbdfwrVCwkIvTZUCzELvEiv2g2ul+z909d1HC/HzJur8EbCF2Meb8Ly2Vn4rEj2EF+ntqUVf+HkfPkfVT84jcJqfRA+TCpKRuzzSHhTVjNrPG9AtJrP1HzebBHo59pBRgnQyHy25I6MPF8bbZjoLGAkeJpOpNxblHpISOVIPf/0j/p4iUr177Dw7bSVP7RFJDnProKp+v8wq+EwknHgoGYfoIwWKnEQOEXDpC+ZFy6D3n5pzJCG40=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:VI1PR06MB5549.eurprd06.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(52116014)(23010399003)(38350700014)(261021121427099003)(56012099006)(10067099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked: UT2OPHAh8AJ5HOFRzjfYnTqNuNdfLg+2FxLYDv8nxpnlorNBo9TwbK1mBkOdapagDk3OA2XbCGcuqd2lKDyiwQmiK0jgw/iBwEu0ySaQHS8M4Pnk5dGdXmDEox7Im4vl4N6vtCZvXAfrviWZu43W8i/n7lPO8y2/VRCMR0zMccnBjgH2S5sNTOXAqjgrCHRxtzDnNGSnb2appcrnOpQq18Mr078GAa9wbnf38OR+4OCZDugNHHm+YhWBB8XhUchUuY7Yt9tXSqsM+70UGg72b9ZH3mF3W+41BFU10FiGxmuefwKmj9NJ5LpNXIIfl6z1q51pp3w+IixQ+OQjVqKOvQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR06MB10127
X-CodeTwo-MessageID: c59d90a7-a494-42f3-bec9-f39b77c79c4d.20261203145108@westeu11-emailsignatures-cloud.codetwo.com
X-CodeTwoProcessed: true
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MAD0EPF000008C3.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	f08bfa63-df38-401e-18f0-08df514cdb52
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|376014|35042699022|14060799003|23010399003|82310400026|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	lCmD/5m5a2rUpI9cfWO+qBnkLkUKf7gPXi6xfQmICA5B6YL5yTMcu3ZqdodLvSzXaiypXdtfnnxo+7OvcRovBCRnGeaJmkJxkwmmljlUavxBvfvtWMcvuzri0XOu+hgwohNoWR18CsJt4G77J5BEJf1vgt1Enh+OvPCjVLxu67Uj7nxfx/APfDCfATTPzgCxn9m4gUlDfQzLk/ZnyIyVni1NSOPakIzTiKcxdHvk+6TEnop2NxrSQszb/FdVXaoWTY7doOxI+fPZinjU/XrRwusYplPunhUaWG8YOgi6EYxyB9ZKGCfUUiQ5QBNFjqldm6TDDuuOie+XPXJJn7MmfIjLxhkzmb8qCnmkK5TyTLvZ36hzWYloZQniq7s0emQzDJozI1Nshb98eB+LSX4q1G0EH28lDmHgp+QWV9bEME9vUKJPP33T3/HvlUY5fj1QtBrPsSvRzYdPJxUlV/Xprr/qW+UboYp4RlfGtAZor5C88CsYi7Rcs7z3QZ8NpLw7pD/dZm9N96laU/Q7h0F/wxKefgjHGDAjb4PF9vRrVX1SEcC1rMeTzm85rOUmCpMYL0KCK2Tvb4u0x1Pq4C0LBcFa/tAmcFpqEHndGDKFEaWUVcTPoxq8uC3PV2EjJ1r+8+/9ktHjleCj4ddx9/hwP+M0KHLk3990r3eG8kYpPYZBIkRI3yVqTy06hwuN8iftsUZ4V12FdSIJmBc8vm+Uyg==
X-Forefront-Antispam-Report:
	CIP:20.93.157.195;CTRY:NL;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:westeu11-emailsignatures-cloud.codetwo.com;PTR:westeu11-emailsignatures-cloud.codetwo.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(35042699022)(14060799003)(23010399003)(82310400026)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(11063799006)(13003099007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FAUuY4ToBKe3jV58wgHwkVjpkaBEj0z9h8qSmUY5j6CeZNxuleihqYwcBPU4NSYJKjZg2KunCk+7F5uuUdccYiJ5mV6QxjiEsz2OJPP91ACUUfTCL1W+Nc9lr2DYI2Kb6FDa5wzJuqFckbNTB5Jd0FxhY/LcSyIh4DjPn4pCsu3HGcVXjyXNThYXXSas4ANLpvRbTms2GPFDBeJPBtM58HTxtG0+3VambPVXa5tzrPDPJYu+fRwocl5RpY4+k4euGY4E7t+DCdeZS5rWqnL0zRMLUDJRtJUviJjTfd244Xm1vuB3dou+pZb4hHBfXUH/diPJSTK8ugcUrkaxq98kpVPn7dbq9ycJhvCUjY8YLFcXemA2TJjRTNSreZc6w7UPvCIM/zjhYtM9/smaZAQl1p5F8sDBvuxhgDsBqtxlFNLxADhcPMubkiOuFGgy4p/C
X-OriginatorOrg: ginzinger.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:51:09.2926
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 70b4f36f-dfb6-4eb5-188e-08df514cde1d
X-MS-Exchange-CrossTenant-Id: 198354b3-f56d-4ad5-b1e4-7eb8b115ed44
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=198354b3-f56d-4ad5-b1e4-7eb8b115ed44;Ip=[20.93.157.195];Helo=[westeu11-emailsignatures-cloud.codetwo.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008C3.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR06MB7293

When resetting via i2c-reset pin, the pca9450 does a cold reset by default
(Power recycle all regulators except LDO1, LDO2 and CLK_32K_OUT). Add
support for doing Warm Reset (Toggle POR_B for 20 ms) instead if needed.

This is similar to the other reset source, WDOG_B, where this option
already exists as DT property.

Chapter 7.4 of the datasheet has the details:
https://www.nxp.com/docs/en/data-sheet/PCA9450.pdf

Signed-off-by: Martin Kepplinger-Novakovic <martin.kepplinger-novakovic@gin=
zinger.com>
---
 .../bindings/regulator/nxp,pca9450-regulator.yaml           | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/nxp,pca9450-regula=
tor.yaml b/Documentation/devicetree/bindings/regulator/nxp,pca9450-regulato=
r.yaml
index ec04adfb9d1cb..e96c8873c1762 100644
--- a/Documentation/devicetree/bindings/regulator/nxp,pca9450-regulator.yam=
l
+++ b/Documentation/devicetree/bindings/regulator/nxp,pca9450-regulator.yam=
l
@@ -133,6 +133,12 @@ properties:
     description:
       Indicates that the I2C Level Translator is used.
=20
+  nxp,i2c-warm-reset:
+    type: boolean
+    description:
+      On i2c-reset, a warm reset (Toggle POR_B) will be done instead of co=
ld
+      reset.
+
   nxp,wdog_b-warm-reset:
     type: boolean
     description:
--=20
2.47.3

