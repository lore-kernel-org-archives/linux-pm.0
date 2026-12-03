Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796325351;
	b=ta9KWaWAgcxjbkpNkC3MD+thmN4pN0aFYTihmrrDE0JsI1XzxUkLyoEewuHH7A3x3m++
	 AeY+EKKEhNapNN1LYuhVk/e/w8gS7vAOJk8TgJ13TdG1wPoBmhfp21Klfc+CgZOB7FPXY
	 Z0oGgwxt4BCOSF69XPSaBSyaGy5ddaKv4TAmmNB7LDMH3uoXh4qTREHRqijKjOxTlAcQu
	 RKkaRcDxSEW8YapA3tYUrjqJwrgemSUuQhoZZH4kK3PosTt8E2s3OuhKh6a6OBMlF9NER
	 JN4RNY80V0g1fFYUMVqtJQtAOjjEagdKFu7n77O9hed89POW8xuyrkLjV2rmRgWaekg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KDR8uOKPjF2mjEns9FydNSvoQLZz2+6M9nm1LSBYcjM=;
	b=qyEia5I9fsPSaIECkj2lJsCycoIIM9UZyO+9vRwl4dWLBybkGLZCNkorZavM19uS8e/P
	 DCzblSJkhU9j8X9ronLE7qTX0RZTyhfEBYRIcYkTc3oknM6jL6hGaKENApQVhF0QHuiYA
	 w5fIurOYNztR5ygm7Rnr7LjPp4cdrLPExHCbWlua1K/MOEPsjBDZpVvkv08j59kRWEJhH
	 Vo8M4qupmTqBL704H055GFcMLrNIegrWlye7l0kQfsCmVTMbsSHhYgVdFFYrY8D2SPB1X
	 tBKuWwKolDSp3/M51Mapj+N86JpyjLkcvNHxOHTk9NT6e75P7yDHPYsDyyB7WVlYPMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=MoK0jLT2;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=aueEANPw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC2E6606A322;
	Thu,  3 Dec 2026 19:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC2E6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=MoK0jLT2;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=aueEANPw
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3IKdXo2027751;
	Thu, 3 Dec 2026 13:15:18 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=KDR8uOKPjF2mjEns9FydNSvoQLZz2+6M9nm1LSBYc
	jM=; b=MoK0jLT2VjnSs/23kOyfbK0iF3qIh7eUrkdvVoXxOBUuZ5zb/X5rc/lpp
	q0spEhQbMKfAdigBZ+T6CyEr/c7MeNEeNnh4KpehTdf7CwDFBh6Uk5ZIJT6xEPTc
	QdrZRqfunTbmgaYoy0pz+LF7n5pn4EJR9Je9V1RCIfhBbRvw5i3xLcDDX1iqfxQb
	IkbyN5wg7inmaZ+c5W2mbNBxUctD2oWm+VVgAf0cmNrBJy+dNjeGrwcS5vXQWaYZ
	sLwfB1ZEYY9lA/ExeF7kgdHajIukHtutOO0yX5cyaeWnSJ0gnWu9DJIZi1qAU6Hy
	QHQ1ocQTgQ8j9gSn3MphFGPT74RLw==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013025.outbound.protection.outlook.com [40.93.196.25])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jbby9gydd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 13:15:18 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c6bEvKV3UyA9aKpi2wZXgq7S+TDQDukOqgaAlsWfnSeX9/Xic4Pl3RarG4fepmnOuWJJDaZ8xVikt5QzvnLuMkVzfiDgfjsYxx8DLJ7nC3P5pp/wICRHgYuuM98xqjGUNC5VJ8JUXPKvv3lxyzCqTZZEI6e5yIdD6QE3QLqmLBzXlUr1129QYq6tM75Yezs/wgnB/kob4n2o8OBf4c8kRg7zx4SVxS7Oy8xxgAxlEct5nNarr8PEjSC0f2tsqyJvHgXCUuq/kc7wTvkqxjCfpYWaKXQAgkrSh9I5iVseea2QjprghdN7/ZHWlAPRISpTKZyuyymF6+UC5hVZwehTRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KDR8uOKPjF2mjEns9FydNSvoQLZz2+6M9nm1LSBYcjM=;
 b=WbOI1sH8ikZjMNhz3mwEdp00eaLcODAELa08s9KEjmVp303601OScy9doDsbX819mpxcUotJMAgfqaC4KBGrEi1ZQx2hKxyWlkDBIBBB4ouAZNIAHpU4p4Omn98gojtOw6Vp8DJanlgEv77uNTfpWedEvsMu/hZQ2fR+GFfm/+sDfFN7IIUbQ51p9v/XWglh7xJzBDasnlSMuxmzC/khpdxLBQfaFSniYFHRmU+est1PrEZXTS52eyIQ/+ZpvvqcI6EC2nlgy9AbHRysZSbA30fePaZtxbTwcaa8P6gDF5iPqBRaKXCGUKASdD+7dNNdyThxv0qtpobOKM5qTDk9DA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KDR8uOKPjF2mjEns9FydNSvoQLZz2+6M9nm1LSBYcjM=;
 b=aueEANPwu8UKxJe+L0S9H7QhegaAmeRRzPFJl5DcmLuXWR6WSAZltIS8QjSefiQeKVDD2yC2gS2k9DTKw8czz9KZcGH0rLyGrMxw/seWlvk+DZITetQregN55AMnfCYrCnDBSYnRSLI2cfB5gKIoIKvbVThdKB7+iUEMJVofvHw=
Received: from MW4PR03CA0353.namprd03.prod.outlook.com (2603:10b6:303:dc::28)
 by CH0PR10MB5147.namprd10.prod.outlook.com (2603:10b6:610:c2::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 19:15:14 +0000
Received: from PH1PEPF00062F2E.namprd03.prod.outlook.com
 (2603:10b6:303:dc:cafe::ae) by MW4PR03CA0353.outlook.office365.com
 (2603:10b6:303:dc::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 19:15:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH1PEPF00062F2E.mail.protection.outlook.com (10.167.243.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 19:15:13 +0000
Received: from DLEE206.ent.ti.com (157.170.170.90) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 13:14:37 -0600
Received: from DLEE203.ent.ti.com (157.170.170.78) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 13:14:36 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 13:14:36 -0600
Received: from [10.249.32.128] ([10.249.32.128])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3JEaev4162017;
	Thu, 3 Dec 2026 13:14:36 -0600
Message-ID: <18427c54-e131-4fa7-97e0-2a05532b2365@ti.com>
Date: Thu, 3 Dec 2026 13:14:35 -0600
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
Subject: Re: [PATCH 01/10] power: supply: bq27xxx: Check for short
 i2c_transfer() in bq27xxx_battery_i2c_read()
To: Lee Jones <lee@kernel.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>,
        Sebastian Reichel <sre@kernel.org>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig_=28The_Capable_Hub=29?=
	<u.kleine-koenig@baylibre.com>,
        Lars-Peter Clausen <lars@metafoo.de>,
        Grazvydas Ignotas <notasas@gmail.com>, <linux-pm@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
CC: <stable@vger.kernel.org>
References: <20261203161316.319090-1-lee@kernel.org>
 <20261203161316.319090-2-lee@kernel.org>
Content-Language: en-US
From: Andrew Davis <afd@ti.com>
In-Reply-To: <20261203161316.319090-2-lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2E:EE_|CH0PR10MB5147:EE_
X-MS-Office365-Filtering-Correlation-Id: 4524904b-cbc6-4a4f-dd54-08df5171c1ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|376014|1800799024|4143699003|6133799003|261009223027099003|13003099007|261026140227099003|10067099003|56012099006|261028144727099003|261021121427099003|261022105027099003|261102123227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	q/e66N+1aaQk6E5UXcImcALTuAKJBqeAAmHRFVCCLdNsmGuLC7xzaziVJijfJdp1MQHK7ZhU5WGJ+Os9ves+dGfB6yZRXqZ1oOFnppH27PvzMngf+m8UJLmbOxoVm9VE0wVO4kUIFKtL6e3NbeDKj59WMxQIY8d3v6QxylqZsZ7R6kkgxbbOkp4QUSS659DZLKkZmUO5jcbVBF2x/YlLhIF5BEHQxlcPRetND6r8uEL57D+WhuQ+hm/SLgNpjHD0tUHhAkZZX5zTAsXmp78E/hvjhRA0uhqxR5ZTSuQ0LNy/w/1VCgfv7kz6zRznrPjqLZkhG7iE8G3ZOVjcjJWsIOsX66uKBwqDmTWDWVG2KQ8MWLCh5zCbEWfEKltBbu7iOZH+4w23hYZ/00RHxzBXswxJYcHMNbKsDI6qsihqwJs1Y5FY8EwsJ42Dw82x1TVk7uGAwMje+R9bGWwCAUg3HsImaPZDrWlE8mu5c8yGEhNEzaNyPBCHgXHX72LLjh5LbGBTPp8nzd3yR2Y9IvNy7qCsNVHwLMG19vEmu8QdQgKtxrg2jmhOXsJHsvv7NvurZR75RnPAlASYxrr6GTn9ml5B9oy1sNzNCA/FXlMY0jFItvEPGZBbY23EpS7TldMJ0wWr8n6mSM03aNkeVbSJ6g==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(376014)(1800799024)(4143699003)(6133799003)(261009223027099003)(13003099007)(261026140227099003)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HXpol0wSJq8B6zR64C0H86LYqJufkM64ttU3SdYLGystiUmGrE+N4fDo89N7m5Bhr6adRdSa0GVxW9O9+cZDNmznaEE0eoyOXV/1Vdlv7HxxJ3CcXWkgmscasbwXEZt78X5lyFn2rJN/zHfa2IomZRGzf1EYgDSwRd5J0qb3Bq3MiZ8bWMzDO2mVf2PyUdoWt4zmmoErcgwKOAYsZesXQgR66Dqxi8v8M/Jx97OeZdQJY+WrbHWxE/mvvAbQDhdOVzQ8Ssgkj6boPsjy6RWBIM595P+gMLSEgf0kTZdox83yCJkU8JRFCFh2UkC3DTiPHFYwRejPIH6DiREcyBgzHLdBLx+3iQ+WHsuUfDK09CL6MOqlrfG/d67zlMCVU0ApgLvPP03pYVTKP4IjbCAkEX95AUj/KVevz5YpmJv4hon/ZgMaGEdJ6rqfr/Rddm1P
X-Exchange-RoutingPolicyChecked:
	IqCNzuX99GKZ+w6P6m2uA2wbPtHTrrDMcug0v6yYz3hfaA9vA77rh9gySkRqvrF9Zb+kID9eWDt+lLuNw7SQqLvGJLK98oquTwhkayFezlu6SqAHvPbJfYFR/ZQiq28/Ng7TmfWYPjlv+TQ/LFRz3CWPXHh+vYrFAgEygY7dSdSWXdH/beq1XJwcDUK0fIJxcE6E+jvCucFBUBZZFtPwrh+KKiECcr2dYed10DM/0hreRLU+2lo5DFl8VaBIq2YYMvun832kvDaK3rCUqAXSfySDKKTF/fP6xWVw++LPMEVBkDZiktE3lYcqfCdstmGKRZNhS1TDbmURMFRuCOXtSQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 19:15:13.5706
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4524904b-cbc6-4a4f-dd54-08df5171c1ef
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH1PEPF00062F2E.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5147
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3NiBTYWx0ZWRfX3ZHn5xN4o1tT
 pv2NK9gPZSGni4r63vKAqZ6i6AAjzyVADmQSxwboSur2wFyvutLhU8PmRcEPFAnro9xG8G8FL8l
 pnTffsVUVmitJimMBUrKqWdgCk5V3rs=
X-Proofpoint-GUID: KzlYfQspjGhkaxe7xpHdDLVUaCC9Wlre
X-Authority-Analysis: v=2.4 cv=OoTaWC/t c=1 sm=1 tr=0 ts=6b11bfc6 cx=c_pps
 a=XslAgrSL5Auaid5C2fKBmA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=PGh7pMeIUxP__qGGKb0A:9 a=QEXdDO2ut3YA:10
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3NiBTYWx0ZWRfX8872ZGpZjRm7
 aZ39jGplu2j/f7dmnGALhuntdkWc2PyxV004FITFXLdO1IvlCv3QB9pyr1ykWin3ifVy/honHMM
 MerYP0bxEGqOLz2MbuDRVV2YkYkAocvYLp/fOjFbe/tFsE8BiwrcsHszeebB4fF8URvK5ZQAGkN
 QNOr93mK1GA+xr+gUljZ9gsJpfe0rU3muNzHfJmgXJ689pp3g4T0vML8qaSP6PBb1d2Pniswjtd
 DvcJlzdoKBjq0nURAX75lQ4bHlVH7FIJ/Y59glEww6uLyakCmjfV9N1gR+oTCqDMWhXEXvldMbY
 wl0GHnUx6HbmTpDvK3Wes6f+70mKclq49xlwX3Vpd62V76uDpabGVnlmd2o7TnKL5MP8VMvyiP2
 +yTyraboOI1v+UJ2BytDB8RhiC6NWZWbRd9c+P/oQQQugIjzMroca9rWhx3XnXBVzYrhi3SYxCI
 DXHQcyXoFalqM2s2CmQ==
X-Proofpoint-ORIG-GUID: KzlYfQspjGhkaxe7xpHdDLVUaCC9Wlre
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 bulkscore=0 clxscore=1011 spamscore=0
 lowpriorityscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030076

On 12/3/26 10:12 AM, Lee Jones wrote:
> bq27xxx_battery_i2c_read() checks only for negative return values from
> i2c_transfer().  If a short transfer occurs (ret >= 0 and ret !=
> ARRAY_SIZE(msg)), the stack buffer remains uninitialised and stale
> kernel stack data is returned and exposed to userspace via sysfs.
> 
> Reject any return value other than ARRAY_SIZE(msg) with -EIO.
> 
> Fixes: 9e912f452931 ("bq27x00: Use single i2c_transfer call for property read")
> Closes: https://sashiko.dev/#/bug/linux-4a9ebf2e-7f83-4151-9fb9-55063a39d5da
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Acked-by: Andrew Davis <afd@ti.com>

>   drivers/power/supply/bq27xxx_battery_i2c.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/power/supply/bq27xxx_battery_i2c.c b/drivers/power/supply/bq27xxx_battery_i2c.c
> index 715ce8b6e401..63bfc868a6df 100644
> --- a/drivers/power/supply/bq27xxx_battery_i2c.c
> +++ b/drivers/power/supply/bq27xxx_battery_i2c.c
> @@ -61,6 +61,8 @@ static int bq27xxx_battery_i2c_read(struct bq27xxx_device_info *di, u8 reg,
>   
>   	if (ret < 0)
>   		return ret;
> +	if (ret != ARRAY_SIZE(msg))
> +		return -EIO;
>   
>   	if (!single)
>   		ret = get_unaligned_le16(data);

