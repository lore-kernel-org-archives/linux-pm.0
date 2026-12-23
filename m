Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798009895;
	b=TbUQZ1hxSZ2cXE6CBocTEsl52RIT+XPcd+AGeUb3AC4Zdzms/qf2bwiuj3HdK0nTJFgG
	 NpYmnulfSTrUKW+h8DTg+DJKKb10G6Cn7dhMINeXVGpjLouxmqIjZEgUREgaRgKNGwFHv
	 MRVCmdGUXGuITh41X8y2UcFwHJyyaxvHdegD51e4n/AYo3KLAb4LntnOz9OIaFoZ9KjU3
	 bhIMT0nRhWLY979DjdiCsOmt+lnhKt8N9LFT0/SmtkcJQAW1jp1nLUOHoO9YlddkXe7Lh
	 VBz1/yrDStmmKZH7XRQf++kvEpyf3R1a0f78omFa5hZ2VncYDvMffRGt9xTMyv19ivw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009895;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wgQJY1WUSlAMW4GzmsCPZfZ6AbI6bEJzJDSazZMQM8Q=;
	b=gP0YyEB19DDwMky/R+VYsbmxx3Rkwtz+W0TAZ7DD8SySlfi/H0j9rm0MD+1L5NjFSk7M
	 7VYA1RjEp7TOxJjTVn/5YDHjk02FjJlVoaLa1Bek/yyxkS8bsrWX+2IViOmKyUZJAx+5H
	 VORwPWqG24fT1nq4ayHHhAHZkBuFH25UjRWYVX9oGAOtLeZPppkh+Lj/gnTOFYEllwGC4
	 jMwAO/42qCjNAnxOHIjW3RkHm14JZfyInEqzNWGRbbSCHdZFxVj5NZqW0cVVQiCjAd7tt
	 pD5QpQMVFXUubtHzkNeo8NjFR2TCRE/wfQZqmNMRJS6IfV5Fcb3Z9VAhu2ULraNYhFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=NxSbvbwA;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=repCfAYV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C7C606A31A;
	Wed, 23 Dec 2026 07:11:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6C7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=NxSbvbwA;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=repCfAYV
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN42hf1796595;
	Wed, 23 Dec 2026 01:11:31 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=wgQJY1WUSlAMW4GzmsCPZfZ6AbI6bEJzJDSazZMQM
	8Q=; b=NxSbvbwAd6ovd0dvSZIGh/piggjzur1x0SLr43irRLBCnevoOfI6A2viD
	3csl1ATSBpW/6POGIlxDqpcIgJpOMvHchRMwE6tcRB70qi6FD+JtnG+2glDFUJcp
	AM6ke/KDZKJz5TwJLYOFrs1xgd344MesMyMfXWrVOryhknL0VSJFr8EI1MqJNiXx
	5pGc+FmhGtEd0z0jEsolFpH8kAtEBQs/ojxbWb/RjpyWNS0tAlR5BZnWTb0Duves
	XA/A/r3UYMsFqufUvUdhJrnS/+gfnwVONpQc7HVnZG7Usv3/5vECHksUKizWohxa
	KiuFEiuYxbC2f9nuat9wtBo1OuXcg==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013052.outbound.protection.outlook.com [40.93.196.52])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqpmj5wu5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 01:11:31 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v+y5+Ju5M68QvnPlbojbsBvKGCcozfyXPQXfzZz2lG+SgHwlSiSvBmk6x89lbntYfjt0AZICll1laVYepCyMH27fG73Mkr2IL5XUbOLf59iaCV+2X/yyVubIcZtsEzvKkPCzZ6LylRD79Nc/mzU1E4ginJksn2BlvgQJnQhs/misdD80GVaPokk4NLwIoB3hZ1iQAS+kWjcpL74xA64GRE/fto2CtpAiDJcd6MxMvhu5Eayz3pk/pd1rUkl3UZMTbkMFvcKXSTftCCGt7jQ+BNKIgZOixzTeQcCgLQgqRrV+2Nnzt0Pi7k2vyijrTWGJ9jFA+T8nqU4C6jPzb5+F4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wgQJY1WUSlAMW4GzmsCPZfZ6AbI6bEJzJDSazZMQM8Q=;
 b=fOKrjY00copgqyeiLaFKjCjytMks8AVyF8CatRpJSaAX8I5eiM2znzMNzcfVgojnFV1U4TA3qtOh7GRbScwMCEzzkdhmtybZt5NsJ06J/MTyJLLAmicK7YlpVK5Mn2L+X9zW5TfUhKYZZcRetWM/PLZVDGhml7XhenEvSYWPD4DX3h1cDnXCQwTXtHoU5osLfQlIJ/PVgX/0kVm+iG56dQWgENtmaj3gv+/SXMwm5UsiHiSyNMHLzS0eoGSQcI1IMTfyrXmovS4NmRwMcZrwNDJ5y2CheXHxT0LrZShwsGDUP4a/PRHYnItroRcClytIDeEw8w6tvcgDYhbVpqQAvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wgQJY1WUSlAMW4GzmsCPZfZ6AbI6bEJzJDSazZMQM8Q=;
 b=repCfAYVdsnXbN3L2e7ApRXoXBWgdMnBZY07giLWSQRZXDIpIUMJG+ffJ1rpSslPEoifh9pTgLFB7IbKt/LDXkngoZWDQSYP7pXhh+ZVhs5L4Q8lq2ll7kver1FwFygnwH7I8Wt+ClQJZLum5j4619/Zm9zfht734QuM+evfYOs=
Received: from BN9PR03CA0461.namprd03.prod.outlook.com (2603:10b6:408:139::16)
 by PH0PR10MB4613.namprd10.prod.outlook.com (2603:10b6:510:33::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 07:11:28 +0000
Received: from BN1PEPF0001854B.namprd05.prod.outlook.com
 (2603:10b6:408:139:cafe::37) by BN9PR03CA0461.outlook.office365.com
 (2603:10b6:408:139::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 07:11:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BN1PEPF0001854B.mail.protection.outlook.com (10.167.248.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 07:11:27 +0000
Received: from DLEE211.ent.ti.com (157.170.170.113) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 23 Dec
 2026 01:11:07 -0600
Received: from DLEE214.ent.ti.com (157.170.170.117) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 23 Dec
 2026 01:11:07 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 23 Dec 2026 01:11:07 -0600
Received: from [10.24.51.219] (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BN7B5Tm1452067;
	Wed, 23 Dec 2026 01:11:06 -0600
Message-ID: <390f6fc2-d56f-4776-8d74-7e3e6f95f42c@ti.com>
Date: Wed, 23 Dec 2026 12:41:04 +0530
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
Subject: Re: [PATCH] media: ti: vip: Fix runtime PM usage counter leak in
 probe
To: Yiwei Lin <s921975628@gmail.com>,
        Mauro Carvalho Chehab
	<mchehab@kernel.org>
CC: <linux-pm@vger.kernel.org>, <linux-media@vger.kernel.org>
References: <20261207171911.59277-1-s921975628@gmail.com>
Content-Language: en-US
From: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
In-Reply-To: <20261207171911.59277-1-s921975628@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF0001854B:EE_|PH0PR10MB4613:EE_
X-MS-Office365-Filtering-Correlation-Id: f18d1847-866d-449d-b766-08df60c3f67a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|56012099006|5023799004|13003099007|18002099003|22082099003|261021123027099003|261026140227099003|261021121427099003|261026121527099003|261009223027099003|261028144727099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	YumCMvkOxb2ETOCfZjLSMco6BmyYvOX2gC88F9CLJfXJ/sk9Tb0T1np43yOtelX+0OaJO5Qw6QV8HSfytQ2sg+RvL031Xl9wxqvZjmJO6N3+vOMGFjHhl5wDFjOLtOlS2G+tlwRgKE5S4LGdutqrznmjemBMgFJJNeaMNUbb8i7NbxQvfJJ6TxYaV4Ole2+H9BkiVy46gAo/CfCk3J3o9mrFVlUDlagy6IWfME4WbwxcVxOWOgOvYNHtRgSKA84esqrBDpcUKmcPS1PGgqif98kZ2eSE4RTclRfA2RKT7KTgg8Ir0TdmiklJI99Y9k3E6UcYdPDRfGYEiqpgp/MurDYWme+bVroODwHPh5KyuP5qxKcWov7XlPMVuzrqq87a7F29v89rLxKA4jN7Mtvs2eopSHvAIuFj3g4dGtuVOvTPI+7VXYTYJwPG5QNzu7stOypvfrt2wBYscZ/WIjy0duSDWAsTfkJ7jMvZjXAxHdXkXwXVqd0NReSlCdNq2AN+d300k2pyInLcfKAZNZz9n4eGmhDCymokY6MUmSEjdNbS08NlXnRgkb9iuJYOXaqU1ammYewnZ8SzW33fk1Vo8WBpyhn9PZsylIbctcxRbAJ07GctA9z+LylsI4EX5J60rn03iO8NPNHqYlsTfBuvlQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(56012099006)(5023799004)(13003099007)(18002099003)(22082099003)(261021123027099003)(261026140227099003)(261021121427099003)(261026121527099003)(261009223027099003)(261028144727099003)(261022105027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	fg9wMLnJW3XtnkZv/VPBK/Rm1PD8cN9KWEvO83kk4fMWB0RYcuiMZuxI1CNSWjRkMQ5ywsewZ7g2f+qPlFQlHz94zUURlB+Aatt7YxLFNjb3B8rUotUiIeHQMakY860WBWGK+zBBRF4JYkHK3LIn1H+a5U599tVDJR9OM6nUAF+MH9M2tQun47FD/1ARCEdvXvEzqCe5kCKuj27OtlHwKGVAwmhsO+SL0SSiSnyxW9xdE2D/HtEkAOXGIsppy//WuLcEWiNdFUr0TPhadvu2LFDXRmENeHgP+cRkoD3Si3FB5BHEjrVGzGEvFimPyc00MzElKroENggaX2GoGpE7PQy/E0ApD2daCovdjpHuoVgGpLKHIbnjVvjz+6Uhid5MHD3Qj9apI7eI8VD/XToAGs8H8BBitKJ58x541qgvuoVtsK7LHvTZCLy+VwW0O2RR
X-Exchange-RoutingPolicyChecked:
	JlbKnpEiKsqJQ1Qbqgeh94sMxYIRftvVuOuzvxUPsp1cPgVgaPjLM6snMm7jp8Dub+Tl1JZXk09A9diZTwBUopfqMQnbo2gb0W8ikZXJe0V8+7RG/nmB2GHWpDqkTHJ7A2STfWvqo+yZpONW7e4yK1RlES7cUwUSMZyM6bHent2IVVgEBBdxx9XrOQEwXsedFAf1cQfiVITQM7jIES4ASIY+UN1aD3SbzgLRKHuMGb1uZ/erKumv4aoP0sanbwdExUhEGoNFKJuS0jAcddltN2dfiYGxXwb3ZIVUOEiRpO9izaahsKLzR53JlWilbZ4eiofFD5tdhZ7/TuBIJsSc9w==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 07:11:27.8848
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f18d1847-866d-449d-b766-08df60c3f67a
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN1PEPF0001854B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB4613
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNiBTYWx0ZWRfXxx1yy8il4gY/
 J4cMbVZ+/TeLX1+5ML/WAtut4qxQQz+MkINCgV27w7yUAs9bgRiZhgeLyiZX0B1VsdY/P4B6mNO
 jETdwhySSdCQzh8ZRVkpBziOKcqGyEBztQ9qygLhl7Dx71kj4Bn6/LoyWkSqKsjon/Mjt/s4yoI
 N+eUIWfHDRtJ4EQKaWmxzC3V8LR+Yj9QSyL9To0eEcAbKHHMTuHTHZbajaPgi2LEaR2VZejMLy9
 kG08SC8eI1sbTHFZoz7ft1tCuj0ZJQsFzhU7A7jIRDhNTQ+vjYhqvngm+9C9E+x+ZR8JMvZo9Os
 98MgGEfhcEeBm3LqUc0ANbEn5OXOZj8uNWKzB8UADF+rEbfuQ7lDjj2CGbTagWcFA0rlhuz2xVW
 ja2maTvYOAW4Q6RAI/x+Fjx5DDCMOxInxRAlPYovRckniGGgo2S7uTv4GTA2PTjv7YoU7oyz54f
 9wS24kwWZsznOrsDMZA==
X-Proofpoint-ORIG-GUID: CYLWq_anI6_CJhYVM983Y8wiVXpLj3iF
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b2b7423 cx=c_pps
 a=6cA/pxPA0XCUgbB+gUSklg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=3U03lHPhSCtvYQlB7F0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: CYLWq_anI6_CJhYVM983Y8wiVXpLj3iF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNiBTYWx0ZWRfXzG5f2mwvv3hE
 b4M7D01qEcmPeN7RVeo1/s3vSrWObMgvMD0gLJzrqtvqetJGXrMJkpzb8Hf7RVcgMa9KE/QWI5a
 V1o3JnC4dCPZu8gLRNVXO6nGzwXBcdA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 spamscore=0 clxscore=1011
 phishscore=0 suspectscore=0 malwarescore=0 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230026

Hi Yiwei,

On 07/12/26 22:49, Yiwei Lin wrote:
> pm_runtime_get_sync() increments the usage counter even when it fails,
> and the error path here does not drop it. Use pm_runtime_resume_and_get()
> instead, which leaves the counter unchanged on failure.
> 
> Signed-off-by: Yiwei Lin <s921975628@gmail.com>
> ---
> Found with a Coccinelle script that checks runtime PM get/put balance on
> error paths. The patch was prepared with the help of an AI coding
> assistant (Claude).
> 
>  drivers/media/platform/ti/vpe/vip.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/ti/vpe/vip.c b/drivers/media/platform/ti/vpe/vip.c
> index 9f71cf0ffa6a1..a5fa27ed8cb25 100644
> --- a/drivers/media/platform/ti/vpe/vip.c
> +++ b/drivers/media/platform/ti/vpe/vip.c
> @@ -3587,7 +3587,7 @@ static int vip_probe(struct platform_device *pdev)
>  
>  	pm_runtime_enable(&pdev->dev);
>  
> -	ret = pm_runtime_get_sync(&pdev->dev);
> +	ret = pm_runtime_resume_and_get(&pdev->dev);
>  	if (ret < 0)
>  		goto err_runtime_disable;
>  

Please fix your get_maintainer. I also see a similar patch being posted [1].

[1]: https://lore.kernel.org/all/20261208051059.18446-1-yigejiang86@gmail.com/

Thanks and Regards,
Yemike Abhilash Chandra

 
