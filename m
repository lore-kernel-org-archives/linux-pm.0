Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.106
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796888200;
	b=km5jzR6ZfKRhOCgK4jjT8uIqEWDLcDXm+A5z644+7lgkva5dc2ca6SSNevLJ6MMMcf/3
	 1AapmdDvxXy/tqBqjA2dp6uw2jhK4X9O1uGf83TO5JDEwr+xIMEir3RBUS+fWtGro5UA8
	 JdVZMYGUkMtHs9RONy0YyWBV/0INySyGk2zFkkCV6nHriebwPkO5RfGHVesY4joo1EK6h
	 K+c8tLmChSIqKOiorLCXx9gUQ3GJ3MPtWbFIsgi31ZFMzwfmYKlBrw3xV+vI8668/NAzf
	 +DbgFjNLURDExvSUhbSM41na5p2f1rxkzUiXM0njk3MO7S3hidtHNWHMz3DbQEWcERA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888200;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Authentication-Results-Original:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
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
	bh=QCRjMEa12/bPDZEV8o1PJjmoGJAITD/raSdtKUVdaRc=;
	b=zcKKF/v13Icyi+zXhiga+AzBKIShnS8YLhOsbXDn9i8tVMxUyjurZcpj3KgBU7rKS1aN
	 +wZuD0KlYelRwNlLdoSsnwjodXa6So9IkWI7GX67qxK9a9+OnoHg2/JGFTXNcOKgnzRfx
	 RhvErFk0ebuQlmmF1jnmh8aFVpYPaFs+7SPyFwLbNCM67DS113s2ytZ9/NslR8iGQ0dHa
	 kmGN/USKoEd53CdCn4d60fyAnDeMKoZOMvk6nXRWIX7TtsTeovNnK3iCeo99d6sABoq4M
	 mcb9vXcJPksAQ0H518uyjWFxfDHePlxJVKFdd/K4fk5ButXrx+v52+9BaIMNlRF4qJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ginzinger.com;
	spf=pass smtp.mailfrom=ginzinger.com;
	dkim=pass header.d=ginzinger.com header.i=@ginzinger.com header.a=rsa-sha256 header.s=selector1 header.b=NbQHdWHA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.106
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021106.outbound.protection.outlook.com [52.101.65.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB86606A31A;
	Thu, 10 Dec 2026 07:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB86606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ginzinger.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ginzinger.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ginzinger.com header.i=@ginzinger.com header.a=rsa-sha256 header.s=selector1 header.b=NbQHdWHA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u1Gy4f7oA9c93/a0Vt7Owk3/LQz5L9I5DtQFMnAIkjRKskjG5iUeN8UkBzUcuTlEtCU3r9F2UDOlrIKDd3ieRkQTRnTWCYPT4pY5ojWhv6JJvJPmkj6Y9cMLzmYWh0cYljI5WY4BtEAY6bhimBn/womyUi8OrppE52h+oh3PU5x4d+kQKhSkKEsPN2sJJDwjZ1CyXIa+xXObzvVgBSodxG7mimIbTBovHbLkE+bI0mX2I4luS4Eh/ZaZ12sLgFMHSyOZoADe1nv+pqxuvU0wEbC4ahgZWwhU3du5qZwyBtxKMc2MlBIQb0yRG+C0hxSPv027Xb1jpXAj/KZar4SFGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QCRjMEa12/bPDZEV8o1PJjmoGJAITD/raSdtKUVdaRc=;
 b=nv7KuDO9I+Tmb0tOrIXplAYrvBB/pC05oxp8sxs4geY/bDDbaQ+CaFU5YlAkuYr/P0XXFs1pHS8V0MTtaXOduqdQjrZOe4cEDdr8ohq+9Aa4Puqem/omyZ00861PwK7orbjmTfzusMdK9k50JbCTWr35o4r0D61YYirXQNrFdJkpZUOzr/9834kDv6W+Us3/MCi6PuOZZ8jGdi61pBqu4Vm8S9YcIQJNR7mowVv9qfWOEvM9X6c/cCn3yOuooh2oGC085CR2pOdp2lxaYhrLBaYQXl+pEvEgn+hKCfKNi3VKygUf8MDxB4tCQOHpcYwvdiZKaz7aRx+F4HOMhUYz+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 20.93.157.195) smtp.rcpttodomain=gmail.com smtp.mailfrom=ginzinger.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=ginzinger.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ginzinger.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QCRjMEa12/bPDZEV8o1PJjmoGJAITD/raSdtKUVdaRc=;
 b=NbQHdWHAb0KCq/FLOu3xDCISVgyXYjwKBPpnDPBblc4tqQ2clOjglJzZNLWowruEi/eF0C32u7MYBb4X7zH9KYqZ71pdbw83oj5RcrepeSFw1X8U976re2a+DSN+I+nJFurTmyJXuPvDav/mEkk2xaDrxnXpaKxwBtwIhYjVz66DB93HkO/PTk4Zu38qMmJ2YAORbqT2SJ+EWiBoiT8sGAejz/tWFqyTb4xSP3K39rWMJVy8y3U8eAoxioYh1mYswjrYE7I6bv1p7q2qp4npgeMwtmqsUnbbrCOj8GqTaXdCLKByYhCvbQtbn4xzkJjuh7fUg5/BGqrupIzZSZyTIQ==
Received: from AS9PR05CA0319.eurprd05.prod.outlook.com (2603:10a6:20b:491::7)
 by PA2PR06MB9398.eurprd06.prod.outlook.com (2603:10a6:102:400::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 07:36:33 +0000
Received: from AMS0EPF00000569.eurprd02.prod.outlook.com
 (2603:10a6:20b:491:cafe::2d) by AS9PR05CA0319.outlook.office365.com
 (2603:10a6:20b:491::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 07:36:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 20.93.157.195) smtp.mailfrom=ginzinger.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ginzinger.com;
Received-SPF: Pass (protection.outlook.com: domain of ginzinger.com designates
 20.93.157.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.93.157.195; helo=westeu11-emailsignatures-cloud.codetwo.com;
 pr=C
Received: from westeu11-emailsignatures-cloud.codetwo.com (20.93.157.195) by
 AMS0EPF00000569.mail.protection.outlook.com (10.167.242.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 07:36:33 +0000
Received: from AS8PR07CU003.outbound.protection.outlook.com (40.93.65.48) by westeu11-emailsignatures-cloud.codetwo.com with CodeTwo SMTP Server (TLS12) via SMTP; Thu, 10 Dec 2026 07:36:33 +0000
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=ginzinger.com;
Received: from VI1PR06MB5549.eurprd06.prod.outlook.com (2603:10a6:803:d6::26)
 by PAXPR06MB7646.eurprd06.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 07:36:30 +0000
Received: from VI1PR06MB5549.eurprd06.prod.outlook.com
 ([fe80::2c95:365d:522:dd25]) by VI1PR06MB5549.eurprd06.prod.outlook.com
 ([fe80::2c95:365d:522:dd25%6]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:36:29 +0000
From: Martin Kepplinger-Novakovic <martin.kepplinger-novakovic@ginzinger.com>
To: lgirdwood@gmail.com
CC: linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	=?UTF-8?q?Martin=20Kepplinger-Novakovi=C4=87?= <martin.kepplinger-novakovic@ginzinger.com>
Subject: [PATCH v2] regulator: pca9450: add support for REBOOT_WARM via
 restart_handler
Date: Thu, 10 Dec 2026 08:36:17 +0100
Message-ID: <20261210073617.1016384-1-martin.kepplinger-novakovic@ginzinger.com>
X-Mailer: git-send-email 2.47.3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: VIXP296CA0032.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:36e::15) To VI1PR06MB5549.eurprd06.prod.outlook.com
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
	VI1PR06MB5549:EE_|PAXPR06MB7646:EE_|AMS0EPF00000569:EE_|PA2PR06MB9398:EE_
client-request-id: 34fee5ff-075c-49d9-91ce-a4b714637d3b
request-id: 47ca66b1-ec92-45dc-ff3e-08df56904e10
X-MS-Office365-Filtering-Correlation-Id: 64cea16d-eddf-4c89-53f9-08df56905086
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|11063799006|261009223027099003|38350700014|18002099003|261022105027099003|56012099006|261021121427099003|261021123027099003|10067099003|261026140227099003|261102123227099003|261026121527099003|261028144727099003;
X-Microsoft-Antispam-Message-Info-Original:
 ErfZGK4RBA7+/ULoFDnZgZdHhsz0T3LZGCOfmA4ZrIZ8CqTME7wxqVRO15SrPuoVhXprvPlaPXKe+EU1msZfM6RugfX2zE0PF3wTtWY6Z3QqNRrTeOZnAjChLc+ndMKZlmNo5pWWyetHDywhOdb5XzVfaX+1p2BN9ozAaLqmtiuMEUB2kKhNzkqUNPKs5N9izR/Ud8gB4Z35SrQK/PXwgIKZMBxVOwY+9DOzIkb/k9CeWc3k3nmQ7cXULtIe14a471Y/h36ExPYXXaTVd/byqvJJt9qZPAWRyJPbjgwKjaufSLX2W5u7PmMLPukHCTUgFDmYBJBnVYgWWuVZCkXivJGwhNq5NsjulrXEIJbBl6PoSDn3zlISEpD09+5iN18EfAzEXGGqPMh72+fpVe2BHeRZoQDsJe79ZiJJCEQREtS+arr1lqbBTfIU0+u3gplKmxrcU+aSxa/2BNpZ0TV9nbxufQZCbBXzyKA8RB1l8xnDwudfbebt7dEuCfzcr0ictskVJkGnvPJerF9e397gk18YqUymLpcLMXQ8+/BVu+jp2JAA5R6krAwqvkQk/iTHII/ZXIpNqFOQk13OzyjkUloX61+cr3MryJRVC8fEK7G/eok5GlXUavsSiXIqWkRokCWEHdXUQQlo27zMQRprif+AtMf1zGP839z8bzaP47g=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(11063799006)(261009223027099003)(38350700014)(18002099003)(261022105027099003)(56012099006)(261021121427099003)(261021123027099003)(10067099003)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked: KKu5n6bXzC7lvUWhCc5geHBd5oyj2RHK/S5dNb2GIaE2eQqBgWq77gwQoWOGN2YOQrV16sOnw+dedPPWKKGbFU8tjCtOe/0Crz2w6HV1JTk9C3HR2VdjOdlpGNDuW9w9hBCFGMXPLVYvJRMoTSBshF1Mh9u2cQSwH7E8MNOXjSTRt5Y7Gr7BMFla4hNC+PRmIU5qT3cmQmQI0sXAx91LZq+ueomcLJed2zSkLPGlmbUQWNn9kPeJogdCw9YTgx6ygL0TOyqXQczzjS6q6mjYbiohqtC8UGt8meZqK5KOpl5xybKL6WsX3o/xcLyol6pegXSu2/wU/Mx6xdrzK8iGJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR06MB7646
X-CodeTwo-MessageID: 6ef21804-ea23-446f-85d3-0cb75f42eb08.20261210073633@westeu11-emailsignatures-cloud.codetwo.com
X-CodeTwoProcessed: true
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AMS0EPF00000569.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	47ca66b1-ec92-45dc-ff3e-08df56904e10
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|35042699022|1800799024|36860700016|14060799003|11063799006|261009223027099003|13003099007|18002099003|56012099006|10067099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	7Zf4SXU6pFcmr7wlDwxCleZUGt324qBvzdKLcQvDchWG2f9Cq63mFFJ/xPZOUnFi4F8qwDu1Q5VfLt/0nEQ3V4Z1/EbUheuv5TQaD+ZHBozsKkmEA/3jvx+Gt28aABo+uVZUZ/uvBIPvSA2k0bWP9V1DXMK5Q7DxEBTwU1tFm8PBycQOCdZpnRJLUsY216URIlD5A1Yrpzn/JE8V/H55yWTuFY7GwoF6G5q35u8ZwGfaj5vLMl9tU1AbnhALw48gAglLAC3FJxdC0yoLGWkvq8FMQNKpRRTCD1yAydgxOmFeIGu0VIV+bR7N/GjoqlUL/TDbNzsFFbAX9eGw64A5S139Kp28EJVoNTIXtxfDvP6sd5vgR8Z94wLln5ILeVmGK4imIfVxxA8DOmnjEh5pvrLcfM4KYLclWnOOmmwoftxi8ghj4N1J++fM4Z4iiq9xNq5ZYPMWpqvvwXNBnmdPAzNrhFE4oa6MUgup9W8Kon4g0U7RkCGldV/5py9xYcFrQ9GrVGDN+zt3sGOqeXCVtBkJf2YwGf3LTRLH4yY1VVP/WoZZwjWkiBt394Orog7jZgd5/50gZjtIA7KgvrD/q3KFB7IKRpjuUzbKN9Cm/i29UciDcVtyu/dE28PvQtLwFGQhvHtPF2bMxZqHcm0iEA==
X-Forefront-Antispam-Report:
	CIP:20.93.157.195;CTRY:NL;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:westeu11-emailsignatures-cloud.codetwo.com;PTR:westeu11-emailsignatures-cloud.codetwo.com;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(35042699022)(1800799024)(36860700016)(14060799003)(11063799006)(261009223027099003)(13003099007)(18002099003)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tfw3S0uFjFqUI3HyuDlny247E+dMrYI2LrdyytFOSZBzfq+GMvEyAja0XqBDq1QBtu6+d/d0WGJGX9tgaXimUy8b6xfZqI3juDKq+Bz1KlXqBebDF7xWuLpQoNR+f5/kJ7R9lLiipteI16GhMJhoHHtnitQQ+odBRNrUhDx/s5vxgYp0fqKnmdQMArGpqlAi87DZ95zZBRoWn8TRa3zxU/lUrFPT4xWHV0ZVEGAFZcQmoM9pc2jYnoP82/GSvb2TZYTPG3GN0d8EA9Z9yYTNGej2Oz5TQ+1DTVRiNMiePZqw6ycr3BRsACsxRuhSnPdDFG2m/KrQg4ndjU9zrQa1Zj6IFycymcMY6Y64PCBwtApLY2U/efhzQ38JJ0/JhBUl0f1m2p0RCWIMRYK/ABMeVIZICqGHHis2y6iHzBeWVcHOWyl47dlzRBMSyQFa7fLW
X-OriginatorOrg: ginzinger.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:36:33.5891
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 64cea16d-eddf-4c89-53f9-08df56905086
X-MS-Exchange-CrossTenant-Id: 198354b3-f56d-4ad5-b1e4-7eb8b115ed44
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=198354b3-f56d-4ad5-b1e4-7eb8b115ed44;Ip=[20.93.157.195];Helo=[westeu11-emailsignatures-cloud.codetwo.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS0EPF00000569.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR06MB9398

From: Martin Kepplinger-Novakovi=C4=87 <martin.kepplinger-novakovic@ginzing=
er.com>

When issuing i2c-reset the pca9450 offers warm or cold reset similar
to the watchdog reset source (where a DT property exists to choose).
Simply hook up the restart_handler() to REBOOT_WARM in order to support
warm reset for i2c-reset. See the datasheet for the details:
https://www.nxp.com/docs/en/data-sheet/PCA9450.pdf

Signed-off-by: Martin Kepplinger-Novakovi=C4=87 <martin.kepplinger-novakovi=
c@ginzinger.com>
---

revision history
----------------
v2: thank you Mark. tested and works equally well:
  - use /sys/kernel/reboot/mode instead of inventing a DT property
v1: https://lore.kernel.org/linux-devicetree/20261203145051.489939-1-martin=
.kepplinger-novakovic@ginzinger.com/T/#t

 drivers/regulator/pca9450-regulator.c | 8 +++++++-
 include/linux/regulator/pca9450.h     | 1 +
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/regulator/pca9450-regulator.c b/drivers/regulator/pca9=
450-regulator.c
index f1c787e6db8bf..4260523b1382d 100644
--- a/drivers/regulator/pca9450-regulator.c
+++ b/drivers/regulator/pca9450-regulator.c
@@ -1193,9 +1193,15 @@ static int pca9450_i2c_restart_handler(struct sys_of=
f_data *data)
 {
 	struct pca9450 *pca9450 =3D data->cb_data;
 	struct i2c_client *i2c =3D container_of(pca9450->dev, struct i2c_client, =
dev);
+	u8 reset_command;
=20
 	dev_dbg(&i2c->dev, "Restarting device..\n");
-	if (i2c_smbus_write_byte_data(i2c, PCA9450_REG_SWRST, SW_RST_COMMAND) =3D=
=3D 0) {
+	if (data->mode =3D=3D REBOOT_WARM)
+		reset_command =3D SW_RST_WARM_COMMAND;
+	else
+		reset_command =3D SW_RST_COMMAND;
+
+	if (i2c_smbus_write_byte_data(i2c, PCA9450_REG_SWRST, reset_command) =3D=
=3D 0) {
 		/* tRESTART is 250ms, so 300 should be enough to make sure it happened *=
/
 		mdelay(300);
 		/* When we get here, the PMIC didn't power cycle for some reason. so war=
n.*/
diff --git a/include/linux/regulator/pca9450.h b/include/linux/regulator/pc=
a9450.h
index bf94df5fafe30..599bf43713a17 100644
--- a/include/linux/regulator/pca9450.h
+++ b/include/linux/regulator/pca9450.h
@@ -273,5 +273,6 @@ enum {
=20
 /* PCA9450_REG_SW_RST command */
 #define SW_RST_COMMAND			0x14
+#define SW_RST_WARM_COMMAND		0x35
=20
 #endif /* __LINUX_REG_PCA9450_H__ */
--=20
2.47.3

