Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796218294;
	b=vH1TgOzIbPZfmKIJi/kLr6k+gJYSmuK9Kb6NO4OXMEGOHXIDYUX/TKPMWX7P0HYLoh7r
	 PU34XKoJIeqmxw1SDAXZpWiJAPCfZEaa1Vx8RbxOQmPUjFhG8u7+1liGt9B9Jyevva8Of
	 Lbl0t+K1AKXxBJwYeOZLaUs36q8HG8LrDBGVv/qzf9CtKmGbSBTBGzAR8IozfiNCdhCIi
	 IGJkbLM7d16OGy2Mz5u4ZsEsOXEYgtAlyFZFIkSIH0l5Ay+4P2C4451o/nh1AIn0CLSyW
	 UXlBrMcdUVHJgs/8JwPGF4xbmEDtp3sy+/9YMDvYfmmO20xlbDkWrY8MI7/PTNNzX0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218294;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=pYM8f9xQtPOJN+L3D/anRMI1f9jrW2VeIUN9eUTTPEI=;
	b=hJwvN3pskhoH/N1aVE1F+UbV/tTtIT30CuLvt+Vb/sE90lZktV+hlQvlWBf9NyPWktq2
	 uS7x6nJkEnqZ/sHL4uq7F8KaEqX1jMfeJL7ExyJckvfLSFOfwgYa7bsSeKtk5/XX1v/9x
	 Q7cHkBWaHXr14RKvDNGRb5BvsHeJ/vRNSCoFvnG9huHpOkMHtyMcFX71inNhL+oACNhc7
	 Cur3WfrAmQyC8MDqV29z7FXpjDciJs713j4R5zD5emBEnlJBEBLZZpoORTVWAJK4CNTsx
	 P74OKmJp6Mt4xM0Zx4USeuP7wK0ZqmU+fdzqU/twOzhTfEgLh1eJEAowJEeQGwhjyHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rfQHJuAa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.46
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010046.outbound.protection.outlook.com [52.101.84.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78393606A31A;
	Wed,  2 Dec 2026 13:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78393606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rfQHJuAa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DGa0C7XVHBBH/a85mNewOo3cOEtKp3Bhm6142GgMEncKfVeCkDlHXL6aRDZuyOe4XY8WlfSCRFZtvU1MxjnBM/jTqQwLYzhaKvVk03zz8Q837nwb3cOQ1ESYwmViq5ouUm9Bfryh23D50rzTAyjAguMV631RQhCppfPJ+g5UQhLir/oyQfgMJVQHrSJ5pdJmrePtynJWPHUMyYfEog1aZRgRYd6UN0Sj8I1Re+2OW6wbEgi0NHhhxSeh5V7ZuGHQxYOyn5Xjo/t/o91e6TZohv0UmkxaYrBcVKtbRHvgWbJa6t9mzqc1YCYMwdl+kUpGbVxfirwJtR4nT2Q8TKBJVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pYM8f9xQtPOJN+L3D/anRMI1f9jrW2VeIUN9eUTTPEI=;
 b=pZjnLa8qx4uEBx5024qcnaP5VDvcwl0GNqgja2Fc5I1038BiP7C5+HsDwTFQwywbJSVTuN0tENvfCby+38yPXqztRAlvCkch1gmOaIvNvIPuoFnJYzjfSvUCgHkDCYCGLx1odIvpZJTmWw6gEsSH0a8SHbOMtzJ1nM1sqTbdUHMFoJavZp9YZgwPPBReVqYrqDAK8VVKUph76tAsp6NV+E8JlZsD1GjaMi9+2amFjnwqNFLIwcSn9VjAR0WNN3dnU7AX069eN2BJh+puXn+IczF/34FOWS8Hn80FKB8F+BAjfa6EXl+skCRBDJTTNwvmEYhrvgNgJtHdXlJaJi6oxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pYM8f9xQtPOJN+L3D/anRMI1f9jrW2VeIUN9eUTTPEI=;
 b=rfQHJuAaMDcNrrI0G7sfx4V52JOy0eA+b/Xn+N2JezCYxt1hM4U1Z4ctzsyYYt+Bpuxqgb+1k421cyO4wJDcA1vpqnGdDFZWX8OdOnmrXNSBeOHjMgsyp5SAjqQfE/flDyLYeWwSWX3SOHobtCvMghPLNYwo3R2OFrBmXH9GXBdKMdwCw14NPW11u8b/E83LiTcyUmQfmdFV0cu7QqnJYL+ZCmAyp2dPEKolJxbo2oiOnISAYfuTC5QqP6r/hRyzLuCpp0g/sJ/v9B6PtukkUuXj7f/Ee5AsJCquiS1vnxdwH0Q9gzQQej2oor0eSrCjC0YlNIFeeYwgZP4ee8imQA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB12316.eurprd04.prod.outlook.com (2603:10a6:150:2c6::8)
 by VI1PR04MB6816.eurprd04.prod.outlook.com (2603:10a6:803:12d::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 13:31:29 +0000
Received: from GVXPR04MB12316.eurprd04.prod.outlook.com
 ([fe80::fc6e:ca22:f065:def4]) by GVXPR04MB12316.eurprd04.prod.outlook.com
 ([fe80::fc6e:ca22:f065:def4%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 13:31:29 +0000
Message-ID: <edf3f21f-e5ab-4e28-a4ae-998e360475f2@oss.nxp.com>
Date: Wed, 2 Dec 2026 15:35:19 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] pmdomain: imx: scu-pd: Drop unused IMX_SC_R_MLB_0 domain
To: Stefan Ghetu <stefan.ghetu@nxp.com>, Ulf Hansson <ulfh@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Peng Fan <peng.fan@nxp.com>,
 Dong Aisheng <aisheng.dong@nxp.com>, linux-pm@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 stable@vger.kernel.org
References: <20261202131826.1333736-1-stefan.ghetu@nxp.com>
Content-Language: en-US
From: Daniel Baluta <daniel.baluta@oss.nxp.com>
In-Reply-To: <20261202131826.1333736-1-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS9PR05CA0284.eurprd05.prod.outlook.com
 (2603:10a6:20b:492::24) To GVXPR04MB12316.eurprd04.prod.outlook.com
 (2603:10a6:150:2c6::8)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: GVXPR04MB12316:EE_|VI1PR04MB6816:EE_
X-MS-Office365-Filtering-Correlation-Id: 239ad768-afb2-4433-a975-08df5078923f
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|11063799006|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022075727099003|261026121527099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	nLtQQPuMe0e/0vCF2q28BoQGDlBK7bpML3GiQw1aOkyojExCmbOW8DCg1pRcj6e4a+RGd9UgJAis5vz0YfeCEe5J6ZFmAE842Yyo3PbU+FulwJ/XVd2O/cSxZZSoWZAsv0e++uOWG1BOeCjzpTP9LHIcaIpY9HwO2HdolHa4afpnXqbZAeQqSJHIaCo4qP23dMmB4GRcg/1+zyOysYoK+e1UMP36/h2wbv2U7VpNPOpO5atBIGV/NoBSTJbXe6qrot6MZQJbpLP+Vtuv0ytO4XGoGeQuO03x/W61jkkJQa9ZMYyAGeV/l8d+EBm12OTBcugbkY7sEjmez2RZ1HthbbX2mouM2k+ZOPQqSGhZyqoCTiipjlvyaei3y5rra1pmTjxSh1gpNw5FyWWMNKSHKqkazMoUTBIS5qr3a4E83a00w3NXtX8Cp6fUEv844icOhRfyHfoqv2TRURysncI1sijTz9sDThRjCcxBT4gHv/dXGW/rIE2zqxeG21HZyBJxZvOKusyzQQ0P/5Uq4bwqD4hggBiCwS69jTA7ipkWbCBjxyN/OebQbCcaQdiieT7wW6UrtZkZ9eA0A+upRZnIC54TOtCMgs+TkRQ+1eGLk4Ch52EHeWR7+ELoc8FdR6llhehtgM0cF1TROb1dXW++XLVWj/HDrfAcF5tSiL/hsJg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GVXPR04MB12316.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bksydmQyMEQ5bmEzWTZJVWZlcDBIbXZPL2s1Q0ROK29uaXVOVW8zUWZaODlD?=
 =?utf-8?B?dmY4MWdkOVNVOHdzSy9lV3BrRlZZUGJFUlF2MHorUE8yb25nb2svNUpPbVZk?=
 =?utf-8?B?OXV1TVYzSXgyZzFESUdsMmYvUmFnbjJZc3VNUEFaT3hJc2JQUUtjQk5CMlQr?=
 =?utf-8?B?OU5DanNmTVJjcFZHczlYWlRlTGU0NWNzc1dUdUZEcVp1eGZWZDJGSDZrWnhw?=
 =?utf-8?B?Y1Nud3V5dGwyeDNzMUVNREFKU2hwUjZJSWszb0pndmR1eHlUOXVaOHdpT2xN?=
 =?utf-8?B?Z1kwUDVWbEZLemlsa056dVNEbHhSSjVCcS9RRkJSaWNjM2ViZitPWis1Q1Nh?=
 =?utf-8?B?MFJnWDBmZnRmRWhHVDdoUkFGV0p4ZmQyZEhYTWdRYkw5anFZRVlSdlB2eE92?=
 =?utf-8?B?UmNJbWFEeHJaYmFOUUpXUWt3bytPOXdDOW1tbVg2Y2dQN1c5R2tKU2IybDdj?=
 =?utf-8?B?K0tQZHh0T3E2UzgzREpnemE4YytGeVZHcWZ4YUJtU0xZQ0l1MmszczZjVVNV?=
 =?utf-8?B?aTJObTVtWmdmYkVxSk1xUmFvbmZwT0pEL1FkcUhQZUh6SkdxNEJZbHJ5VGR2?=
 =?utf-8?B?ZkpRT3l0V3g1aDJVcGxnRXZRWUFFZEFCTnZZUEZQUE01QnVERllCNnBzc3d1?=
 =?utf-8?B?U3pkK3BOQmVQZkpGd3hUb3l5dFV1VmRabExCalRzZXpGQlRiaHh6WVQzMTla?=
 =?utf-8?B?WkdXRVBPU1RESldsTStFQklaVjc0UXlWTldaZ04wckVXeUlPQVM3SnZzaFA0?=
 =?utf-8?B?cWdJZmpoQTltdHVxSk9McUxNRTBCc1dHbUFXeUlDcnptZXZlWk5MUXNjTHpV?=
 =?utf-8?B?L1VvSGtPNldOek0zZGw3WFN4WVRrcXplbUVSYjNLRjNDOWEvSGVzUVRDOGRL?=
 =?utf-8?B?cTRQcG0rRDNpU2JrWlRjb3g0cUdhcGk3TTFDbjlObk45c2lIVlMxUW4vaW5n?=
 =?utf-8?B?MDJ2emdhRG5qZW1rbXd4eDM3TUVxTWtnd0M4Z1k1SVZUamk4aG9IZldzcUYz?=
 =?utf-8?B?WWxpNzI5SVlPQTRVdzh6WXBrUU0zT0hobHp6UFZWK25NSU1wWldmSVFZT0VS?=
 =?utf-8?B?ZlBjbDNVY3JsbmJ1N1AxWnJiTnNneksveEFPdlZ5YVZlWFdpbUpQYVdkSXhZ?=
 =?utf-8?B?VWxBSDk1UGhrakYvdXhUYklzbFJvR25JWlFGWU9ucmxEU1JVQUt0akI3LzFz?=
 =?utf-8?B?aThnSXF5c0RzdUZmeDBLYTNjM0ZCZFRxZ0lxV21yTWJaZW8ybmUveGU5Mmwx?=
 =?utf-8?B?UWMvZlA4TEdFeVNNNnYxei9EU0FPYmdqV3FocWFKTmxpWCs3YUF4TG1obmRn?=
 =?utf-8?B?MWZ6WTlDc1ovS0wrS2dCWXRVbHZXeTIwdU9NTnJOT2YrSDg1TXRhU3ZxRjhV?=
 =?utf-8?B?WTdWRzlTbUdiUlNhUXRPbzBRb3Y0VHRqQlRuLzI2MFVra0FKbDVQNUwzMU1U?=
 =?utf-8?B?QW9LaG5BYk9JejZSdXViS2tNU1BTUXptYUdPdUI5T2Y4K3gydUdPdkFpMGNI?=
 =?utf-8?B?eVlzWWY1cktWSjc1L0hZQythK25CYzNOVnBIMmtmckhOeDFGVldZazJ3aTRn?=
 =?utf-8?B?alVqQWdVZWxuL0t1YlFQUDAvTkZnd3FHeTJVRFJmMnNMcHp1RWdsaTBIaUVh?=
 =?utf-8?B?MW10UXVXYU5mMEk5TEVMSHhYb0lpL3h1TWlDcmxBbncwN2VDUVpTeUZZWDF1?=
 =?utf-8?B?ZDE0YlJtSmpydmE5aVdFOG1EZFgzdE1GSHh1cEpsZG9ReGI0dHZYRFZMVmxl?=
 =?utf-8?B?WHNCem52QmU4RnFQckhUbER4c1dpdVJNeUpidjVoemN4UTExM2dFUXdxbFFm?=
 =?utf-8?B?aWF6WTdYeEczcnRJRjVScGJGZ21ZTU1YRmhKT2ZHVFoxQzNTc2xCUVIrK0lZ?=
 =?utf-8?B?OXQ4a1cwTmgyMkVuNWpvcUxhampmM05aRjRkbUc4M1J2NHlUNCtPY09IUzA1?=
 =?utf-8?B?TFg3bWVoRXpmdUdld3F1NThVMEkvWFhuYk5UMFo1eXUwQkwySGd5WEJBOGlZ?=
 =?utf-8?B?MXBFTGM2NVJKL09VWTd4bnhCdHFXaGFGaURXRElZMTYxSjFZVFdtMFdIOUQ2?=
 =?utf-8?B?U0UwYjIwQ2piK2U5WXVTQjlzdFlhZ0FxZWNZYXRKRWxXUFNjUUpNei95UnMw?=
 =?utf-8?B?ekdlajdLNlpCRER2NDBoMVlvOXF0eTN3V0dmRzBnMWhSYXdDQmloeExWMktp?=
 =?utf-8?B?NTBGalh0SHhiMkI2OUhHdTNMSjVYK0NpU2lyZGxTazhLNi9BQ2pZMDZ1YWZr?=
 =?utf-8?B?b1BROG5rMHpQVEh0dGlnMUorSEZ0L2crZXVqemxjcy90UzJXRTdxSitLa2Y4?=
 =?utf-8?B?VHRVN3l4WlBXdW9ad0tvVmY2Y0dMTVA5TWhRbk96c1FKb0M0akNnUT09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 239ad768-afb2-4433-a975-08df5078923f
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB12316.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:31:29.2380
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3Y2rdg1/Mmr9elbbPSt1e92VI5KKRoU3o+kM/auT15982Jb74agRqEU8ZSywCihXVwwnopYrsGs/CWaNUWmojw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB6816

On 12/2/26 15:18, Stefan Ghetu wrote:
> From: Dong Aisheng <aisheng.dong@nxp.com>
> 
> The MLB (Media Local Bus) resource is no longer supported by the SCU
> firmware, and no device tree references IMX_SC_R_MLB_0 as a power
> domain.
> 
> Since imx_scu_add_pm_domain() skips resources that are not owned by
> the current partition, this entry only results in an extra SCU RPC
> call during probe. Drop it from the i.MX8QXP power domain table.
> 
> Signed-off-by: Dong Aisheng <aisheng.dong@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>

Reviewed-by: Daniel Baluta <daniel.baluta@nxp.com>


