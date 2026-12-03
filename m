Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796309476;
	b=uNbdZJsRlTreJSLXVy87ZRCXnZjJRe3UdfUtBgl4Kc5oWhfPCuiW8ZaA+1WliUlpK4XU
	 CnL7db/1eBsak4U3Hmz4AU3sbdMsY7ywJXq/1x1/vAqg19GGyNURCR6wddErTscQmZXjR
	 qZCTJqLuk/ijJr1/Mvh++XKtJaW2AVdsQOb751bIC4ywHYX6rRPAtseZ+sSo1QzqEWaLC
	 z5m9ROsxn5G0K8C5+uqWenvuthQaqyJegf9Fc1O3sQw7YWBoXVWWoMyPbB9YXD6yfTUBh
	 dbBb58u7foCjcppEPXa8+jTHpKZMhROqZAWRdjn5tTpownYPIfy8ldl/gQCjRK9uUzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309476;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Authentication-Results-Original:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=3DhhtDuxLBZHXSHOSQiadKEihCPnCnIuDcWlFlYfXpo=;
	b=LT/Ad+jUaK2W1crCCqlWlzWXvnGhBHw1UD2ItvZDT9VU80G1PyDKvx1ldo7I4dmvxSqN
	 GphlS6D1iA+L4pUZ9XAoQpVv5PMRwqnPWZUF/r69ddViRSlR82114c5V9/wRdpfomaHKx
	 9IlJttziz6r+LaIE+1/KlaTdzm2hblCoK9VnDfn2yuwGWT4YmajTjnWlCyfHheHvfdGis
	 Qe9k8WT+WTIprAaqWS7Ukl/i3SY0sezSkMjrJ9XM0lkRhiNboX3TYUQ88n4DtOGmTNS9N
	 Au3Ean8Q9KwrFRlOruiiwGBE0A1LfKVt0uWC13kEhWf+U+ED0qIy66nS0+Eueo12feg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ginzinger.com;
	spf=pass smtp.mailfrom=ginzinger.com;
	dkim=pass header.d=ginzinger.com header.i=@ginzinger.com header.a=rsa-sha256 header.s=selector1 header.b=0nUnIeX6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.128
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021128.outbound.protection.outlook.com [52.101.65.128])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335DD606A32D;
	Thu,  3 Dec 2026 14:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 335DD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ginzinger.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ginzinger.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ginzinger.com header.i=@ginzinger.com header.a=rsa-sha256 header.s=selector1 header.b=0nUnIeX6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kC/l2PXTb8sS4ClDDtM5kh58Xw4kH3P3vr1ItnRiAgv9pCEhH7KTN1upWjRL2YLDrU88PRY/7Mbj2BZdHcY4mTlz6hWH7jTuuTukWJWRg2HFl/idSgvZ1DMQCRXmtdwjTjwh9lwcnKMm+qL3Fp43i8Xd6TMlPrSbErqSjlTyZ7V2hTVoKJCVqZPo4va+eVamYye2kyYxQOOuf3YqJ0m5gzI2gtUwGxnVdtHHdMFGibHU6NHpjYbga0H5pG6DhrByPfgkb4TjVYj3j/xIkszyFqWMwLJSY0OwFUfaG/DOnzhMP+6oC7eNQpFswe59jLJsdne2WZWT/CgMBqi0uR/FcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3DhhtDuxLBZHXSHOSQiadKEihCPnCnIuDcWlFlYfXpo=;
 b=ks0E1Q+5U4x2rBKTCNXcGAOnVhxNYO0Xx6j8f8e++3xfC5lzbVMHq4XzGqOwEV0eqWSzUL7rhH37JTL/cUsAn1c37jNBJhykc+6AHo4Bqnm9ds+8Evc1Ib4oqpimESWmmvGlynCcePVUkisnJ5EE3FcpLX9Z6lyiciX2vNJUnpffZXn17FyExdol1EvCWV5wCBl9l5MbUW3+hQkO1lb/BajUobWE2MnfGyCPnDA/112VRZfamVyEysvoaf9eh7pUB9oY7XgC3mkImSdtdwONMrd9az0haNrWIkfRU4jiu0FyNtuLr0+j4yG/qYgrzFSt/+IsA790Pxx2OncxkpGjmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 20.93.157.195) smtp.rcpttodomain=gmail.com smtp.mailfrom=ginzinger.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=ginzinger.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ginzinger.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3DhhtDuxLBZHXSHOSQiadKEihCPnCnIuDcWlFlYfXpo=;
 b=0nUnIeX6xAiwDI0Sik1x58h+yPMf2vMJHBhOtB6OvNEpeOB0wJm3OS712GS33FSDL18H295oqiviUPY7Vb1C0sgcaDDcHHOld1YUYIHaWniE55EuvL3HfrUVD5xV/t5XKs6LPrhlaCVg3GwBPV4+nBV3smsNnBWlPJs9noFkRONyoGT9ZhU7oi/u45k4mijH+7AXIj0I2Os4fQcnGqhNHPry1v7huA9FOLp6Sc/ytuR5LG3P4V2furWAp0pludG/Y/RMH8Q8U7ad/7U635LlX0R3IZZ3FzFVM2wynN8J8pUIpnvRG/eD8PhWD13vNoM7Ftkl4AR0kXddIS7Db/7DgQ==
Received: from DB9PR06CA0009.eurprd06.prod.outlook.com (2603:10a6:10:1db::14)
 by DU0PR06MB8575.eurprd06.prod.outlook.com (2603:10a6:10:35a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 14:51:10 +0000
Received: from DB1PEPF000509E3.eurprd03.prod.outlook.com
 (2603:10a6:10:1db:cafe::40) by DB9PR06CA0009.outlook.office365.com
 (2603:10a6:10:1db::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 14:51:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 20.93.157.195) smtp.mailfrom=ginzinger.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ginzinger.com;
Received-SPF: Pass (protection.outlook.com: domain of ginzinger.com designates
 20.93.157.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.93.157.195; helo=westeu11-emailsignatures-cloud.codetwo.com;
 pr=C
Received: from westeu11-emailsignatures-cloud.codetwo.com (20.93.157.195) by
 DB1PEPF000509E3.mail.protection.outlook.com (10.167.242.53) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 14:51:10 +0000
Received: from GV1PR07CU001.outbound.protection.outlook.com (40.93.214.98) by westeu11-emailsignatures-cloud.codetwo.com with CodeTwo SMTP Server (TLS12) via SMTP; Thu, 03 Dec 2026 14:51:09 +0000
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=ginzinger.com;
Received: from VI1PR06MB5549.eurprd06.prod.outlook.com (2603:10a6:803:d6::26)
 by AS5PR06MB10127.eurprd06.prod.outlook.com (2603:10a6:20b:6ca::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 14:51:07 +0000
Received: from VI1PR06MB5549.eurprd06.prod.outlook.com
 ([fe80::2c95:365d:522:dd25]) by VI1PR06MB5549.eurprd06.prod.outlook.com
 ([fe80::2c95:365d:522:dd25%6]) with mapi id 15.21.0662.012; Thu, 3 Dec 2026
 14:51:07 +0000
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
Subject: [PATCH 2/2] regulator: pca9450: Make i2c-reset a warm reset
 optionally
Date: Thu, 3 Dec 2026 15:50:51 +0100
Message-ID: <20261203145051.489939-2-martin.kepplinger-novakovic@ginzinger.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203145051.489939-1-martin.kepplinger-novakovic@ginzinger.com>
References: <20261203145051.489939-1-martin.kepplinger-novakovic@ginzinger.com>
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
	VI1PR06MB5549:EE_|AS5PR06MB10127:EE_|DB1PEPF000509E3:EE_|DU0PR06MB8575:EE_
X-MS-Office365-Filtering-Correlation-Id: c83dee49-aeeb-4621-b766-08df514cde8a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|1800799024|376014|52116014|23010399003|38350700014|261021121427099003|56012099006|10067099003|261026121527099003|261028144727099003|261026140227099003|261021123027099003|261022105027099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info-Original:
 3l/fttZh61j+6TWH+MbafCgR2zjucaBGDINt8BfO3u3rl8IlUbcYBsJdV71WFhuTGFrN4evwjCN3NVhqUTQjbdBxclhtbBati4KvdYaFXer/4NPdTceGLST548JMEjtBYZjZ5YpynxDRwqk8biHdHS5lXUuy25ZkK+EHTIOcGVct/IfsXh5YreA1dAqInGSuct1BeT9ZiB9bNHomq58WtzSvNrx+8j7LfAtXAWY7Bh4zyJbio0Mu7VbJ+0FHDudVzQ+b2bLufhcoaQfvADIfJHItHn/hPmmO51LvEd54lQY94mAN+uHfTV+Z+FnKDAJ+1yQMN2mM0+M6rIGLA4TQMEqN+upnEIW/iaI3IYx6CTMSN5F10Y3yPsGIyTxGvOWNiVHzxNr+Tp9c8QuwauapWgZQNpUZ8Gv+HlPzynwwr1rl2e+tklz8alrNW4J4uKj/EQ8ryp6HPCfCeyPdm01tzNex2xoNE2fUtYsumArSN4ME+drG5i3RskxyyuRzcgtof1JqKvghvUyetYk+oeCLRlIOnh2C698+1mVSRnZ6EL0BFO5JuaLAZvpPFQ1je1wKmMJpZ2LceYulT6vTEz5GgUexDFI/6JpGEPU8IBcTK8Zk+npgxNfEOJvWxrhW9lK2aqyZhMUCdNoOiGuG09J1Jl48ZowCf8TW/uAM6C90fxhRILSgrlt5en4FUTZ7XaUridIw7zB+yDV2YRigGbL2HPu7uQ0ERTGtJG4dl8hA7sU=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:VI1PR06MB5549.eurprd06.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(52116014)(23010399003)(38350700014)(261021121427099003)(56012099006)(10067099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021123027099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked: fBi5HfRYiFljjkB5kEcG59akUXdsgkNqgCUqVSxfaonO94SjY9vg14UbPNBaExZUTPdvXa847YXlMwt+v2lPsdb2o1leDdwxI6LmpK6pUV7E0Pcd6iHRgD9sYHP1mwo1AW7SqhGY4L9geXj/1UCfTZpW6hnKpvhWC+fac3t1sQDQHmAw7e80lRee0qsXSge0mYfUENsWGkBPfM5MUHCgC0k5ejag6GvOtSg7BL/7/IjGJJVly7B6TpvsVL1tdfvJlaCS0lCwuO1RJGVshNs7oS0Jf0ZZz4kJTcG+YWfjPLFS/rxI2roucsI/4UIqdJyjTx6CpKZBpo1YGHuUB6nPTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR06MB10127
X-CodeTwo-MessageID: d2cb7dfa-3db2-4f94-a659-2e7906bd0da4.20261203145109@westeu11-emailsignatures-cloud.codetwo.com
X-CodeTwoProcessed: true
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB1PEPF000509E3.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	e294f007-4a17-4547-a6f1-08df514cdc04
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|35042699022|376014|14060799003|36860700016|23010399003|22082099003|18002099003|13003099007|261009223027099003|10067099003|11063799006|56012099006|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	2vs/3TeJ0smfi2UAmRDECQv5AVazc+DVONlLezIqmW81O0TgQph6vDqonPkRmxbMjmrhulOEuvOBmhmLeZ0r7+z1ajrOJWiwcx+wn1PSNVks2FJv5biKlaFOiketDUi5WYsL5s8rCPr0f/cpcD3cbkeFJKR2/oIS9vatgyW1ZUhPbIan5obI7tyLuOe7MSrwjJV3t6UVTX5357xygYxKv4g7WsNVPR2P9QEdEFn7Q2AtDGGZdCo7ZAtAw/yR6PtQWEEING+ITbIUZcz4ADKDJYO5iwOA1DKyjUvFszyvH2iuwb61/OF0iQoen/A2P6wPxtucTMureBWXCUTfE8QOpcPxv+syVYvOixs5v6zcd2P+nT/DFpc+eHyMF3zYDuRwIKnQWHcGmuthr/d2RkoPyHAputGdWwrXc1MfC7i3OIazxxSeAzm4vwCQ/+h85fCVF/TcCBaIXRtPrxF/5Mv6Lp2Aa23ppRgrFdMB7RgBA1uFveh30QFjdeMYqawhaPwkNDm9iYiWFJ4fFklrNAQJfQVwrNnn3zQ1DqYcW/CvEltrv2xITQQBOmvVq6UA2QIRpAI/k9XJckZljSIY6vTdxekSPJ5xn7J3MPb/GaePtmSpORdDl1nVi+DKsQNR27gtjoTSLswTWiCIL80ygyqYHHilkXoDJQ58I4kcrQHOj0sgknPAAok/WNxnfv3aECI+2Li2J24pW11oi1ruxEOp3w==
X-Forefront-Antispam-Report:
	CIP:20.93.157.195;CTRY:NL;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:westeu11-emailsignatures-cloud.codetwo.com;PTR:westeu11-emailsignatures-cloud.codetwo.com;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(35042699022)(376014)(14060799003)(36860700016)(23010399003)(22082099003)(18002099003)(13003099007)(261009223027099003)(10067099003)(11063799006)(56012099006)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JVKJ4p4cpOxr8cUd+3Xr69hIEES0BFb2N8EhoNGLsggnuK74KT9dNrCsGPXe67AApYpwsP3mRGvcM9hvXVC/kKwUEsgdtBX+i/TgHllQqy+EaLBv/Lsh6Ar5X7nqk00qJ2k/XblF8/TWQVncU6OYGC9+54Q/LyPchMGNDBlxb+HOOVVMsVFa3+9JvuSAW/wH6E/acaBc3HoHx0Uly9RK+nDcYS/m4GA0A/Rn1wFcLgXLx18U4Kth2a3s6oFb/wpF2GN1lATJ1ai8SGfldnkHfMzsECdhHe2b8QDsNm4kzTukwbHEMU1PGBwa30ssrEh+mP577zJe+HSWz0gkUt/pTgzyYo5VjGV1gRaEPktjSFMsJdEQjXo7sucIwrlzz4sh4DkrKO7lYGTrWwKMC/3EEq4bgcsc9qZeUmKvuhQOqqUmvXII9buWNzx/waZR/0Hi
X-OriginatorOrg: ginzinger.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:51:10.1302
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c83dee49-aeeb-4621-b766-08df514cde8a
X-MS-Exchange-CrossTenant-Id: 198354b3-f56d-4ad5-b1e4-7eb8b115ed44
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=198354b3-f56d-4ad5-b1e4-7eb8b115ed44;Ip=[20.93.157.195];Helo=[westeu11-emailsignatures-cloud.codetwo.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509E3.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR06MB8575

When resetting via i2c-reset pin, the pca9450 does a cold reset by default
("Power recycle all regulators except LDO1, LDO2 and CLK_32K_OUT"). Add
support for doing Warm Reset ("Toggle POR_B for 20 ms") instead if needed.

Implement this using the DT property nxp,i2c-warm-reset.

Chapter 7.4 of the datasheet has the details, see
https://www.nxp.com/docs/en/data-sheet/PCA9450.pdf

Signed-off-by: Martin Kepplinger-Novakovic <martin.kepplinger-novakovic@gin=
zinger.com>
---
 drivers/regulator/pca9450-regulator.c | 8 +++++++-
 include/linux/regulator/pca9450.h     | 1 +
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/regulator/pca9450-regulator.c b/drivers/regulator/pca9=
450-regulator.c
index f1c787e6db8bf..8423abc55612f 100644
--- a/drivers/regulator/pca9450-regulator.c
+++ b/drivers/regulator/pca9450-regulator.c
@@ -45,6 +45,7 @@ struct pca9450 {
 	int irq;
 	bool sd_vsel_fixed_low;
 	int default_t_off_deb;
+	int sw_reset_cmd;
 };
=20
 static const struct regmap_range pca9450_status_range =3D {
@@ -1195,7 +1196,7 @@ static int pca9450_i2c_restart_handler(struct sys_off=
_data *data)
 	struct i2c_client *i2c =3D container_of(pca9450->dev, struct i2c_client, =
dev);
=20
 	dev_dbg(&i2c->dev, "Restarting device..\n");
-	if (i2c_smbus_write_byte_data(i2c, PCA9450_REG_SWRST, SW_RST_COMMAND) =3D=
=3D 0) {
+	if (i2c_smbus_write_byte_data(i2c, PCA9450_REG_SWRST, pca9450->sw_reset_c=
md) =3D=3D 0) {
 		/* tRESTART is 250ms, so 300 should be enough to make sure it happened *=
/
 		mdelay(300);
 		/* When we get here, the PMIC didn't power cycle for some reason. so war=
n.*/
@@ -1223,6 +1224,11 @@ static int pca9450_of_init(struct pca9450 *pca9450)
 	else
 		reset_ctrl =3D WDOG_B_CFG_COLD_LDO12;
=20
+	if (of_property_read_bool(i2c->dev.of_node, "nxp,i2c-warm-reset"))
+		pca9450->sw_reset_cmd =3D SW_RST_WARM_COMMAND;
+	else
+		pca9450->sw_reset_cmd =3D SW_RST_COMMAND;
+
 	/* Set reset behavior on assertion of WDOG_B signal */
 	ret =3D regmap_update_bits(pca9450->regmap, PCA9450_REG_RESET_CTRL,
 				 WDOG_B_CFG_MASK, reset_ctrl);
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

