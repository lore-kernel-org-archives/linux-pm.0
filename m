Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796623485;
	b=WZX80iKPgWcYI+pOh/grFJgxFEosstlGrzDXuiDX1hZzXKmRjQc50JZYjZy6EBqTdz8i
	 YNFcO4kf5DazO3R8jckEiu+g8zMLdJMaLYUcU0+3Yt1dYRyFBM8oCpggvqqd43oqIH3z1
	 r1/+XNwsYh8hiDQG2w7B26LcDX5L6Sw5t59DXgPavbUDF+hmpQQweaIU5NeE4ofPzPMPO
	 qcLZE//npxAoGXu2RDNU7ymGXHcgqQrQBgKAFSOGvW7Cbb8oMC1xVC0qybonlcezWHq7t
	 RVVjPYsae+e4ylKCwoSAinDQDY3l/dCeFmNY+KdTbcwNQP1CZMZ4CeaAW+wOUzkz6OQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623485;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=b8GIBh+x0wb/SNK4wNYliCE8BwgiKO69yTJEl1UChtY=;
	b=jJnfRZFjvx9A+2CRxSarMv6mMNjJ9/Aq1OWH21FEIF8VWPlaVvpcKRVGtnxVi/sHGDRq
	 8DRnsJekxc2Q7MHu3F8XG5Up99ELASo7iAW0uMXrHw80N/PNWIYouo0BFSuJnKUd2lqgp
	 yKtsG2XvT+GweiPBEsxV0A+3o/SnC9GCPL4rw+GVBMXVldT3MT55jJYmmp8tMPHbkyImn
	 ZCJCqQrOhGtBoumg1icZd1iws5NMmtc7sb8P2QrFyy+n8wunYhfpMb0XTWo8TP0vq9TGX
	 17hMt8W+lRiPDjNihh8ewj8+3DcJtH9qCVpPRqRCZ0N+PlS9aFANgrviQL298j1bmlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Brq5AHeE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.17
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013017.outbound.protection.outlook.com [40.93.201.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 522CF606A31D;
	Mon,  7 Dec 2026 06:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 522CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Brq5AHeE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vI4TSiKPI1gLi7n/ibCqTydzMXC79MaEANcjw2Gd4Fpg72bhaWzLeRgOqimckb05kmVPLcZPr47rAEmUqOJQHn6TaHdnpDlBITjs08SpW2oaUcno5IPTbXTgapDF/G0H/tIHaNnQ08oPFOIpEMQKt7dZONjY4GDIV4AOif+43eGRIFKa/HU2pMVUJndnYmbVQr8yaRCv5noYIgCAGtBNh0CAgVGsRzJX3BMNRFgwgWXiOVYlidWTFoliTOAo6bqnqb5IDY1lU0duuu6qfLVWh4ufZdrPtaz9r7p8vbfwA1XZvHjzjB1Gc809j7lSPIt1EbVxjV8WgRIOIL/9xadzYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b8GIBh+x0wb/SNK4wNYliCE8BwgiKO69yTJEl1UChtY=;
 b=j8vLSv1wkw8lvo7AeiQHLr5XuEZ3ZU8tC1MNQSnoitwEbFxyLKasg7NvTgulFFTsmGQkm8YzsbalVI01eOrSgqqHmwXfcZ41Zv+O4H3IXbHx5C9XyW8f3EsgatTwSK9fkP/RORTY17a/Sdy67gaRV05yv043DiLpkumMsUgUtS4q5nVKEVhQjWw6rbYpoDsdgw4PFOP0D9M9CLN2ElK5MTnELoFElI2oLXezCqDOgT3IIF9lueW04xlHVSLNY8fUnoQ/p5qpLj2JjmX5Gx8NRfg8+dJwEkNTRuCzKKUb+yCYYbixrCyX/seN3WySj2Esi5X+Z3ewV1lWNJdPIHp37A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b8GIBh+x0wb/SNK4wNYliCE8BwgiKO69yTJEl1UChtY=;
 b=Brq5AHeEp9WgU4adBJ5/shjnNo39ULzX2FHDXg9r9AQceghUsMZHs548GU6yU2LlLhTNjLkAMpSc/5+DMvfDwDXZ89MzlXmrFwRr5ZRhPVOTdicV/EdIXWa4isyBex5fr6o+xtIEx6hJuri+UuJem0OjlTJnG6RP2EgDhs071n9GNZncJH9jGBPGDGSW9DNLdfHiZTUhHU/HLFFlM2Tq/fsMZgWmdfKBQlEWOjH/orfD8TDbiaYXeOjNXwflmd2D4jLd2anfHl/vGLyOUeQOucGvYw+U1yioAzYObCZOKzAUH9T2rDGnNrc9RziFJCD0mVogmsUC3e9FWec8+WjIFA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by CY5PR12MB6405.namprd12.prod.outlook.com (2603:10b6:930:3e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 06:04:34 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 06:04:34 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, stable@vger.kernel.org
Cc: Svyatoslav Ryhel <clamor95@gmail.com>, linux-pm@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Patrick Fischer <admin@tsv-stahl-riesa.de>,
 admin@tsv-stahl-riesa.de
Subject:
 Re: [PATCH v2 2/2] thermal/drivers/tegra: Avoid SOC_THERM calculation
 overflow on Tegra114
Date: Mon, 07 Dec 2026 14:58:24 +0900
Message-ID: <tWk_tOSCSO-ERQBNKCn24Q@nvidia.com>
In-Reply-To:
 <20261128-upstream-soctherm-t114-v2-2-abba0b143037@tsv-stahl-riesa.de>
References:
 <20261128-upstream-soctherm-t114-v2-0-abba0b143037@tsv-stahl-riesa.de>
 <20261128-upstream-soctherm-t114-v2-2-abba0b143037@tsv-stahl-riesa.de>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: TYCP301CA0024.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:381::14) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|CY5PR12MB6405:EE_
X-MS-Office365-Filtering-Correlation-Id: df7c0859-b1db-45e2-aeef-08df5427f6e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261021123027099003|261026121527099003|261102123227099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	yzUeAvOfDMnnf9m9RkUaMCd0x35D00dfgYchIEXezhzHHlRlgGydSfrUal7BoAsRxOIY6bghyw0ebKwwQMi+DJL1/crFRIcQr/hYlRAjSrhW9S2EgpY1NZ5QrKYhQxvJdHATHTCKdaXgV6bpD50uefAivp6lkznJ0SiA6s0FRoEegadJNvpJo+7TzdUbc8pjvFTiSQRtvKYzxA95VhqDxgu/7/BLAel+J97zy6jq3LmhIajqxtNuIDELiUFg4NyQr8YWLkxcVLQ5ayuQ7dl+Ss6JO1b82armlwVwPbJV+mwFLf4NaxcB3wIrH4IqZMAVSySKf2QkntXr7b2nEHCP0iloIiokwIvlO57ELTgW4Qx0wiFSohDr/2KDmKP2OqZe4v6dVb78q8vnuAqQXzbX0crTP8WSBKYvVH1LegF1mOO2Chf3vUpXPElCyrX+x0e4jhhUVniXejYYpDnO1hVDWBHMtbwrbuQeFA8iRM8JrGS3X9hIH7djvHLUW/ARl5802VVw3rTBfxyKUJqkUKAzs3Lj158GsArVUqBJfN9VuAcxPZc1W7o45lfHfYdQaCzD8qlJb0MvMBKxZyl+wBkMjfkalBYwosRAu5c6xQ3OY5qVVeEr5hVx5UPJJ2mfWbi2QTvrtwZi2pmO/NbgE2qsVzwoTQCMMkZlkJ+MEQvGp3M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR12MB9161.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261026121527099003)(261102123227099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T044aFdoNmpQZjJyTS93ek5LankwQ1VZdVFETVMyb3lSZVhldGhwbzVaZzYy?=
 =?utf-8?B?S2tpaFUxV05BTVVKSEpOYldFQVlPK3VKR245NFhhLzB6NklmWTk5eWdjZnZ2?=
 =?utf-8?B?M2NFMmgrc3Q1VGxEdG15VE5kZFErdW5NQnlMTi9tMTBYalVzT1hFQS9FWlda?=
 =?utf-8?B?T04wcndRVHJ0VXpJckhvdisyWXVUd1VlZHU2OVVtZ2lQeklGa29yWWhYRnNB?=
 =?utf-8?B?U0tFd3k2V0hqKytSV1BBNTg1U041clQvczZ1aEdsMU5DU3U2cmJaQ0xrSG5y?=
 =?utf-8?B?Tk1wdWpyK0lienNPeEFJRlJ0N0xxRng0RnYwbG9HaStBdlNJMUJxQmlTTGlY?=
 =?utf-8?B?d2paRElqR2lmSTF2TWJINFl3MjVNeFVaWFg5VnhjcEY2Smk5VXMxUjNSelND?=
 =?utf-8?B?ZEhFY2NXQUJwTFNjeW81b0lRWE5INHk0TmhPZnA2ajcxT3NPSDlmNVlRL3p0?=
 =?utf-8?B?Wkp5SkdURXh3QmxHT1hJb1RsNjZrdlVxekQveVgwQjQzQmpwQlVHU0RTTVdB?=
 =?utf-8?B?dlhaUmJvdm5TNC80ODRaYWpCMW0ycVdZYjRwVU93UERZdXJ4U01ocjVjK01S?=
 =?utf-8?B?NGF1UFNESGs4SXhqZFoyaW5sN3hpU3BCTG1aVzh1bDQrRGR4RUk5d2wyVkQr?=
 =?utf-8?B?N2lUdGdvc3BYbnJpR2RiQ29yZjV6NGFubEhtME1VL1pQNXNIYXRQVXExaXJI?=
 =?utf-8?B?NEZKTGRxaUR0VEJveDVqSG5vWDI4WVZ1TXYxMkluV0N1cW8vVmplZkhIT0la?=
 =?utf-8?B?RXZzRTlvS0g1RHd5aFNRREc0dUhmTDNUak1PK3pLclE5Lys3RzRVbjBXTnJS?=
 =?utf-8?B?emRkdkZxSlpmYnNwb0pYdzZ1cjd2aE5sZ0tZcDhGb01iUmwrQ2swVnBaaU9q?=
 =?utf-8?B?aDd1YnY0ckdqSVJhWDhHeXJBakhwV3dLdDh1MTVIS2RPcmhjWURtVFJ3b21Y?=
 =?utf-8?B?dXlSWFU4ckJFelJhN2dUVG91clE5eEk0ZTVyMmQyam9CbStHM3IyT3ZkbmRp?=
 =?utf-8?B?S0IyM0FIOGJIR0hmWG5TNG1LcDE0dXgxcmx2SUdINTY1T2tydkVrUkgrcUZI?=
 =?utf-8?B?QkZ1QkQyY3Erb0xKSlUzd1JqdVRVbXB1QVpGVGVxcVdwdi80N1lUQU0rTkFq?=
 =?utf-8?B?UXR1dzhTbDFmeEFNeTh4U3VHUldjS21DTTRnV1UxMkxkdDY1S2Z5cjByekkv?=
 =?utf-8?B?WENxRXZvYmEzbE1od1lDNUt2UFI5VGxma1ArTDE3cGZONWNhaGMrY3FOMUx6?=
 =?utf-8?B?eVl4eUNZb2pmSXBoejFLQVNuMThWalJzSllPZjVBWE1TTjcxbFh3amNjL0NO?=
 =?utf-8?B?cHFoVWpBQkZyL2ZWNllaU0ZtdGIvdk5URi9NRmM2cGg4MzRxREhjVmUvVERF?=
 =?utf-8?B?azVhWHZNQkxIZ1k3bzlJU1kzelU1USt6NTdHejdEKzdoQ0lTaGVYRy9IUkNU?=
 =?utf-8?B?M0VPUXRlM09tblcrU3hNM0ZObG93ZGgxMGJMaUduUzdsWEtQN2M3TGJZOGFU?=
 =?utf-8?B?aW1qSElEQ01yYlYwTFp1SW9Cb1NnOWFndGhqbmh0aXJwdmlBK3IyZitQREJG?=
 =?utf-8?B?WmhUSVVzV3NkKzhFQUVxYVhRZm93ZGZhNUVNSG82MXBTRjgycDJ4V3hMSSt6?=
 =?utf-8?B?MGpqVHg0MEtHVlpBaWxTMDh0U04zT1RBeXhQbjdlaXFqTEYzRXQyMkpEOEpL?=
 =?utf-8?B?MFR2d2MzM01MRS9oNGRFd2tndmc2U25XamswSWIvYlc4NlVIcEFvdTkzYmd4?=
 =?utf-8?B?MkdEM2gxK1hnT3FMOEg3bVdNYzlUb0hGZ2QrMUxUYTFEc3A0UXVka1c0NXd1?=
 =?utf-8?B?YjBlQ3pHKzVEeS9Mdy9Jd05SZzZtZSs2dFdsNU9pdHQ4TEVhbXZoL1M2em56?=
 =?utf-8?B?TS9UQjkxRWtxR1dxVUV6VS8xbUtodEJHVmVob1pTb0dXQVA2Q1M3eWozWmh2?=
 =?utf-8?B?NERwdFJTWVppY25TeGtpd3pFMFVXQmV2UjhmckpBQTBpQlAvQTRkQUgyUXRm?=
 =?utf-8?B?NkZ6dGZINmNsMDRaTGxudjhyeWd1MXJ1VlNsNmo5TG1meDlGTm1XVnZYU3hq?=
 =?utf-8?B?R1A4ZGJJWE5KeG8vd0ZuQlByeHNKYks0aWJLTWI0SkRDaHk4TWJYdm9QdW1G?=
 =?utf-8?B?aCtYMXY2NFF4ekkwMGx1TG5vbC9vOUQ4bHdKVzhGUHBGV2lkM2dQUDNqS3lm?=
 =?utf-8?B?WHFFbnZpaEh1cW5URGxQT2JHV1dTRUlDdmRUaUkvWnlyYkFoaVdlYVBjb1hI?=
 =?utf-8?B?K2ZENlN0Q3N4OHNPSHQwTG5SM3dLZkNtdlVadmRGNjlIR0hwZEtSb3YreUsw?=
 =?utf-8?B?N0gramZ0K2JFSVhNQlo3T3JCNTdNYmJ2Snp1WmoveDhTUzliSXlJeUUyMjdv?=
 =?utf-8?Q?XYnZzLtvYTQpeKaqRYXLEGRhdtjYV4LMhcymFElXp1vcd?=
X-MS-Exchange-AntiSpam-MessageData-1: KSmvvPTqD5AYgA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df7c0859-b1db-45e2-aeef-08df5427f6e2
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 06:04:33.6018
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BHuwsPf2BOjyu7AdUj3Ti8XvHlUUx30KxPAtvqDNYlGqpy0PLwPS9Sso2X/vfIyEc+bLbGOpN4PJ+wAaSjHcnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6405

On Saturday, November 28, 2026 8:44=E2=80=AFAM Patrick Fischer via B4 Relay=
 wrote:
> From: Patrick Fischer <admin@tsv-stahl-riesa.de>
>=20
> The SOC_THERM hardware calculates each sensor temperature in units of
> 0.5 C as 'THERMA * capture / 2^13 + THERMB'. On Tegra114 the
> intermediate product 'THERMA * capture' has to fit into 24 bits; if
> not, TEMP_VALID is not set for the sensor.
>=20
> With the fuse values on the tested devices, this leaves very little
> range given the current logic for calculating THERMA and THERMB,
> topping out at values below room temperature and 53C depending on
> sensor.
>=20
> Fix the issue by introducing a lower precision mode where THERMA and
> THERMB are halved before programming them into the hardware, and
> correspondingly doubling the temperature values read from hardware.
> TEGRA114_THRESH_GRAIN is also doubled so conversion of temperatures
> into hardware threshold values divides by two. This is the same
> approach as used by the downstream kernel.
>=20
> Tested on an NVIDIA Tegra Note 7 (P1640).
>=20
> Claude Code evaluated the register dumps from the device and wrote this
> change from my measurements.
>=20
> Fixes: 9d522a877b6f ("thermal/drivers/tegra: Add Tegra114 specific SOCTHE=
RM driver")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/all/22816196.EfDdHjke4D@senjougahara/
> Tested-by: Svyatoslav Ryhel <clamor95@gmail.com> # Tegratab (P1988)
> Signed-off-by: Patrick Fischer <admin@tsv-stahl-riesa.de>
> ---
>  drivers/thermal/tegra/soctherm-fuse.c     | 15 ++++++++++++---
>  drivers/thermal/tegra/soctherm.c          | 21 +++++++++++++--------
>  drivers/thermal/tegra/soctherm.h          |  6 ++++++
>  drivers/thermal/tegra/tegra114-soctherm.c |  4 +++-
>  4 files changed, 34 insertions(+), 12 deletions(-)
>=20
> diff --git a/drivers/thermal/tegra/soctherm-fuse.c b/drivers/thermal/tegr=
a/soctherm-fuse.c
> index 2de1d0cb676e..bba563961da7 100644
> --- a/drivers/thermal/tegra/soctherm-fuse.c
> +++ b/drivers/thermal/tegra/soctherm-fuse.c
> @@ -118,7 +118,7 @@ int tegra_calc_tsensor_calib(const struct tegra_tsens=
or *sensor,
>  	u32 val, calib;
>  	s32 actual_tsensor_ft, actual_tsensor_cp;
>  	s32 delta_sens, delta_temp;
> -	s32 mult, div;
> +	s32 mult, div, coeff;
>  	s16 therma, thermb;
>  	s64 temp;
>  	int err;
> @@ -147,11 +147,20 @@ int tegra_calc_tsensor_calib(const struct tegra_tse=
nsor *sensor,
>  		((s64)actual_tsensor_cp * shared->actual_temp_ft);
>  	thermb =3D div64_s64_precise(temp, delta_sens);
> =20
> +	/*
> +	 * With lower precision the sensors count in 1 C units, which keeps
> +	 * THERMA * capture within the 24 bits the hardware calculates with.
> +	 * Halve both coefficients in the final rounding step.
> +	 */
> +	coeff =3D CALIB_COEFFICIENT;
> +	if (shared->lower_precision)
> +		coeff *=3D 2;
> +
>  	temp =3D (s64)therma * sensor->fuse_corr_alpha;
> -	therma =3D div64_s64_precise(temp, CALIB_COEFFICIENT);
> +	therma =3D div64_s64_precise(temp, coeff);
> =20
>  	temp =3D (s64)thermb * sensor->fuse_corr_alpha + sensor->fuse_corr_beta=
;
> -	thermb =3D div64_s64_precise(temp, CALIB_COEFFICIENT);
> +	thermb =3D div64_s64_precise(temp, coeff);
> =20
>  	calib =3D ((u16)therma << SENSOR_CONFIG2_THERMA_SHIFT) |
>  		((u16)thermb << SENSOR_CONFIG2_THERMB_SHIFT);
> diff --git a/drivers/thermal/tegra/soctherm.c b/drivers/thermal/tegra/soc=
therm.c
> index f74acf13b24d..0f6e5455ebb4 100644
> --- a/drivers/thermal/tegra/soctherm.c
> +++ b/drivers/thermal/tegra/soctherm.c
> @@ -413,9 +413,10 @@ static void enable_tsensor(struct tegra_soctherm *te=
gra, unsigned int i)
>   *   TTTTTTTT H______N
>   * where T's contain the temperature in Celsius,
>   * H denotes an addition of 0.5 Celsius and N denotes negation
> - * of the final value.
> + * of the final value. With lower precision all of this is in
> + * units of 2 Celsius.
>   */
> -static int translate_temp(u16 val)
> +static int translate_temp(const struct tegra_soctherm *ts, u16 val)
>  {
>  	int t;
> =20
> @@ -424,6 +425,8 @@ static int translate_temp(u16 val)
>  		t +=3D 500;
>  	if (val & READBACK_NEGATE)
>  		t *=3D -1;
> +	if (ts->soc->lower_precision)
> +		t *=3D 2;
> =20
>  	return t;
>  }
> @@ -435,7 +438,7 @@ static int tegra_thermctl_get_temp(struct thermal_zon=
e_device *tz, int *out_temp
> =20
>  	val =3D readl(zone->reg);
>  	val =3D REG_GET_MASK(val, zone->sg->sensor_temp_mask);
> -	*out_temp =3D translate_temp(val);
> +	*out_temp =3D translate_temp(zone->ts, val);
> =20
>  	return 0;
>  }
> @@ -1287,7 +1290,7 @@ static int regs_show(struct seq_file *s, void *data=
)
>  		state =3D REG_GET_MASK(r, SENSOR_STATUS1_TEMP_VALID_MASK);
>  		seq_printf(s, "Temp(%d/", state);
>  		state =3D REG_GET_MASK(r, SENSOR_STATUS1_TEMP_MASK);
> -		seq_printf(s, "%d) ", translate_temp(state));
> +		seq_printf(s, "%d) ", translate_temp(ts, state));
> =20
>  		r =3D readl(ts->regs + tsensors[i].base + SENSOR_STATUS0);
>  		state =3D REG_GET_MASK(r, SENSOR_STATUS0_VALID_MASK);
> @@ -1325,14 +1328,14 @@ static int regs_show(struct seq_file *s, void *da=
ta)
> =20
>  	r =3D readl(ts->regs + SENSOR_TEMP1);
>  	state =3D REG_GET_MASK(r, SENSOR_TEMP1_CPU_TEMP_MASK);
> -	seq_printf(s, "Temperatures: CPU(%d) ", translate_temp(state));
> +	seq_printf(s, "Temperatures: CPU(%d) ", translate_temp(ts, state));
>  	state =3D REG_GET_MASK(r, SENSOR_TEMP1_GPU_TEMP_MASK);
> -	seq_printf(s, " GPU(%d) ", translate_temp(state));
> +	seq_printf(s, " GPU(%d) ", translate_temp(ts, state));
>  	r =3D readl(ts->regs + SENSOR_TEMP2);
>  	state =3D REG_GET_MASK(r, SENSOR_TEMP2_PLLX_TEMP_MASK);
> -	seq_printf(s, " PLLX(%d) ", translate_temp(state));
> +	seq_printf(s, " PLLX(%d) ", translate_temp(ts, state));
>  	state =3D REG_GET_MASK(r, SENSOR_TEMP2_MEM_TEMP_MASK);
> -	seq_printf(s, " MEM(%d)\n", translate_temp(state));
> +	seq_printf(s, " MEM(%d)\n", translate_temp(ts, state));
> =20
>  	for (i =3D 0; i < ts->soc->num_ttgs; i++) {
>  		seq_printf(s, "%s:\n", ttgs[i]->name);
> @@ -2159,6 +2162,8 @@ static int tegra_soctherm_probe(struct platform_dev=
ice *pdev)
>  	if (err)
>  		return err;
> =20
> +	shared_calib.lower_precision =3D soc->lower_precision;
> +
>  	/* calculate tsensor calibration data */
>  	for (i =3D 0; i < soc->num_tsensors; ++i) {
>  		err =3D tegra_calc_tsensor_calib(&soc->tsensors[i],
> diff --git a/drivers/thermal/tegra/soctherm.h b/drivers/thermal/tegra/soc=
therm.h
> index aa4af9268b05..67d4ca149e59 100644
> --- a/drivers/thermal/tegra/soctherm.h
> +++ b/drivers/thermal/tegra/soctherm.h
> @@ -122,6 +122,7 @@ struct tegra_soctherm_fuse {
>  struct tsensor_shared_calib {
>  	u32 base_cp, base_ft;
>  	u32 actual_temp_cp, actual_temp_ft;
> +	bool lower_precision;
>  };
> =20
>  struct tegra_soctherm_soc {
> @@ -133,6 +134,11 @@ struct tegra_soctherm_soc {
>  	const int thresh_grain;
>  	const unsigned int bptt;
>  	const bool use_ccroc;
> +	/*
> +	 * Sensors count in 1 C instead of 0.5 C units: the readback and
> +	 * the thresholds are in 2 C steps then.
> +	 */
> +	const bool lower_precision;
>  	struct tsensor_group_thermtrips *thermtrips;
>  };
> =20
> diff --git a/drivers/thermal/tegra/tegra114-soctherm.c b/drivers/thermal/=
tegra/tegra114-soctherm.c
> index 688104f28052..0a30103c3f74 100644
> --- a/drivers/thermal/tegra/tegra114-soctherm.c
> +++ b/drivers/thermal/tegra/tegra114-soctherm.c
> @@ -23,7 +23,8 @@
>  #define TEGRA114_THERMCTL_LVL0_UP_THRESH_MASK	(0xff << 17)
>  #define TEGRA114_THERMCTL_LVL0_DN_THRESH_MASK	(0xff << 9)
> =20
> -#define TEGRA114_THRESH_GRAIN			1000
> +/* thresholds are in 2 C steps because of the lower precision */
> +#define TEGRA114_THRESH_GRAIN			2000
>  #define TEGRA114_BPTT				8
> =20
>  static const struct tegra_tsensor_configuration tegra114_tsensor_config =
=3D {
> @@ -206,4 +207,5 @@ const struct tegra_soctherm_soc tegra114_soctherm =3D=
 {
>  	.thresh_grain =3D TEGRA114_THRESH_GRAIN,
>  	.bptt =3D TEGRA114_BPTT,
>  	.use_ccroc =3D false,
> +	.lower_precision =3D true,
>  };
>=20
> --=20
> 2.56.1
>=20
>=20
>=20

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>



