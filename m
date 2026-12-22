Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.88
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797933990;
	b=3i3+H2pD5aPEaXpr738iw5b6iRR3aCOtocXTKY0ZU9E4XgaET2wTDlFfnjSwtZbQtPzL
	 ARqTuKl65DMQVTEgraASDn4AUPtubam1EmDUX/rmfa/vfpEJ9VYzdA8XSPOVa+VKUZdbm
	 qa8mwglWFk0MZglh0m4jPhS0A0qY7NmMfP52KglZcYHvwx6ul8+ncDVFSvaoMM97/kzJt
	 YG/JiuzRNjNCRcyoYJ93PEx34uq+u01lRBKl6yKrR0ZgUE9gqi5iFr4bfz6NUklmVbFkc
	 7wGySt3rK6k6Q4u7/rtbsVNLSBq+OT2eevZdGY/e2B/xVep8VUaSmHqcuqomVMbgEGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933990;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	bh=F6lABnBuwlT81ZUp9zgtKrjEGWA1PwDpPNqNjnJbow8=;
	b=rkAcEuBhEyfMWQIGVyh4pSEyoXbfsyb2g9QRLiLXEKwTZ7dAtYgWobkQJTLNEecPh8hG
	 xFrjzE3lSuLOELBzjx0zDUEPHw3h1smgruAA7SaQh0b8xZUTdhQfTG2jwgz8mD3v6scxa
	 y3Dy1UxGgbgad0dN2a3ILRXHC8LqEtSIywawHkA+PXSPv9sVPgRcpiwAlqCKa+vrLBJB1
	 ZAimHFPmipdPdMid7rAZrJrLXHFTSfLbenO0kJ4ZRj89OnlPxblz8hZdjIBeQmoxnZu0H
	 NOH/Y2xKgrMQYXNdBtKPp67Ud2NhogYEH1zgSNGYqvcACRuwjHvysGLlaKXsXifsi+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=jHrT+n0t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.88
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023088.outbound.protection.outlook.com [40.107.44.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC12606A338;
	Tue, 22 Dec 2026 10:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC12606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=jHrT+n0t
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DN83cl9qECOIQWYdoyvfak5mP9atpZrFpGJkaa/yVDmJzBPIZ5no8p46UAp2Uq2zlQXCKwA4IItG0zVBpovW+LsBcngcVlA/XqQ0mOzU9AwEaVwFBrpHDUkBqtPUPlI3qF4pBd689SXmqMKW8NIiezFD2Un4VSVoKeCQtJMXLArSY7gs2Lztlw8L2ge8SUmDtO4jpOs2dlqH4EBKrk/72csV/JeUpQXC45yhb3OU3/52GaUMAQlEYy3WjyeToV4pb6QwNNqjj9Lh3qZbul+Gsfnbl1jWqWlswYiyoeLIqdENYLi5TFO+fVlpcqsjZrmaMi/s/admSZXVZN8aE9PBmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F6lABnBuwlT81ZUp9zgtKrjEGWA1PwDpPNqNjnJbow8=;
 b=WGZMG4deNH7pwbDiWeTTPvcm+jvHtz3ltOrNedARxG9z/uI0SBqL55zQopy08B3dxb+o0AS3cBVDVBxozbiHNFsoNqCdVxvB1WV816wcyExZHfgG4PO2S2YBA33i1u9soUYHcwokLFqb6+8PF3EyehDBjI8+LnVJqyc48jlPXJuo/CQTcwf038g/ShaUKivUMqWOhcdjGpXQLSEWC9Lsj1w2l42ffynaQKqmDF5cjk9jxZEwteOGS6vyTmtep/f3Qry6QlQnKyNiVmpVHfUj4WL8QN6cdG5Dl9LFfpYSqa1uy2GvqkIuwGqtkk/mjzOPzRAkoMteROOw8p0Kxwvyrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F6lABnBuwlT81ZUp9zgtKrjEGWA1PwDpPNqNjnJbow8=;
 b=jHrT+n0twdhcHxPmzb5/EmH/Jqfdd+SC6vlN3ftgal+DBird6IlqbzGfCVCDCN6t9BffA1VoC55FOrA8m/jXH0cy0+fZOr/1AvGFxOVAp2ZLl+dY56d8M3082HoyIS9ZZdkO/LrFZIf37Nk9keyapUdwKrx0YhRrVZpWaByBnPcM76BSsoto3Pm/7HuuqkiVWrnEiNRqGvvj/a099T91KlJi1l8pP9vPiIncwfoTi5pusJ+CqaQPw7m3G5dRxOp4ZQb479Fwd5PeygeSl+ORONO/bw/gCYPCwXhR6CDr2WhurXVtk+DEOD9XUJJ/n2sijPar1c0E+z26C637eUEBuQ==
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com (2603:1096:820:6d::13)
 by TYZPR03MB7460.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 10:06:25 +0000
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e]) by KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 10:06:24 +0000
Message-ID: <fdfb4b2d-54c3-41f5-ba68-91e7f2b3864d@amlogic.com>
Date: Tue, 22 Dec 2026 18:06:10 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] clk: implement sync_state support
To: Brian Masney <bmasney@redhat.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Michael Turquette <mturquette@baylibre.com>, Stephen Boyd
 <sboyd@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Xuyang Dong <dongxuyang@eswincomputing.com>,
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
 Hans de Goede <johannes.goede@oss.qualcomm.com>,
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>
Cc: driver-core@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-clk@vger.kernel.org
References: <20260626-clk-sync-state-v1-0-4156d8196dc8@redhat.com>
From: Chuan Liu <chuan.liu@amlogic.com>
In-Reply-To: <20260626-clk-sync-state-v1-0-4156d8196dc8@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2PR02CA0052.apcprd02.prod.outlook.com
 (2603:1096:4:196::18) To KL1PR03MB5778.apcprd03.prod.outlook.com
 (2603:1096:820:6d::13)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB5778:EE_|TYZPR03MB7460:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9dd34d23-4dc2-442f-b19c-26e959ec9909
request-id: 23b6f696-2791-4767-432d-08df60133c88
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|1800799024|10067099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261026121527099003|261026140227099003|261102123227099003|921020|56012099006|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	jD6o4m6XE5nOGkgj0EgnxsF59yKa+nWYlw3iM0etL3X+OXkEUddP2ofLc089ng4SBaE+4KNZrTrybcOcrttqrlHNutYlCXMDQjDtfoy5pIFeV42/+PFq6IB+m1nz4s5qV7LFZNMrEtRVy+t+WTOS/DjoGW91jUexbAEE9hmLSS5r4bG4ceqBpqCIafZ/02/m0FqHjaUgHuxRJuxhN86y0yHAQ9L9+qMwUhMdW6czhW0JLApJeYIviI4xJwSlJaSg8oMKpabPKec3PibKo9ZjElvYRPtU6kVmoHffP9nzN8QKXBAXo6vZbPacq3qvZSjOWgtfA2V6xz4DDlaD8lWqNMyaDlIM49aIij/8QRtGf4BrJjscjWsNcjJaUVVL1nw3JXjKhPnu60Iut1tG2wUe0Vg0lAIc2Zvw45SsVpLt/1hdfQOprda1BaNgUa4lho+MBzevB/h0Tx9Vds1Yet3ehFByc6U9ZV0QnF610pQexR9bJWxbbS0nP002PA9wy4McEn9oWaVIGSbzyQ55HfOf53EzeYDahwHAJJzPle1b2fa9fMyBp1XSicPNXZytFPasGrcBI2/1PzrZu8fO6VSukewno7C1Uk5k347FeMJ0s4zLD6k9aNd++ZXjjatmzdUVi7UbyD7zIdjiBsSy3XTdvw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(10067099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261026121527099003)(261026140227099003)(261102123227099003)(921020)(56012099006)(11063799006)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NlR0Q1V0QnF6ZmRVNGMxOGNxMzFvUlFyQm9OUUlVeWs1VlcyZmNkZTFyQmNV?=
 =?utf-8?B?THJLSlA2U2U1Y0s1Z3prOWdzSTFJRjFvVG1oK1J2aEZtY2Q5S0JuanAwanZq?=
 =?utf-8?B?Snc1TmRFeEpYWkRSdlNMOGx1ak02UnR2a0djdzAzdk9KL3E5bmFLTkd1OUNZ?=
 =?utf-8?B?cW5BWHdDMG0zWlAyTjdUWjhEZEpxbHRqQU5VeTBVcUFmd054YmZ5K29tM2RQ?=
 =?utf-8?B?QzhJcmFYODJKejdDRTBLVHh2NTlxQ1hReGVUQ0podTBocERtZzEwSHhkbEdz?=
 =?utf-8?B?cmxNclVxOVBKWG1TU25ON1JXZEV3a01nR1Z1MzZOK1hWQ2d1aG95TytJdit4?=
 =?utf-8?B?WnJIcU5iK1gvOGV1M1ZiRCt4SkNnWDdJNGJTT1dwamdMWngzK29nd1BwOTRr?=
 =?utf-8?B?VUZmTldxUnZGbFU1QnlvUjVoWWFCMW1ReU9CS0xvbk5oL3ZZVVRnTkV5bk1m?=
 =?utf-8?B?NVliZDhUc3BmdCtScTJ5dTRkN21uajN5czZUdm9qcmRORCt4WXpTV2U0ZXd2?=
 =?utf-8?B?RGJOemhPaTQxU2F3Z1Y5WkNacWpGUzZLWGhrRDdSWWlkcHdpR05oeDdyeDB4?=
 =?utf-8?B?MnhBU3FMOUhLdFViZHBiWHZhZ29lblVEYXcvMkpzVy90MHZYS1FXTm5CU2t1?=
 =?utf-8?B?THFlaHhjcGxkK3FGZDdud1IwOE8ralYybng2Q2F2UU1QYklIRnFwNzJhRER0?=
 =?utf-8?B?a1RXc0lHVzFqVXpBcUltckxnbWJXMmpBMHJ2WU9Ic29oR1hCQjBLeEhuYmtu?=
 =?utf-8?B?MGpEL29GdjUwMElqMzZ2cFhva1c4T2k3bEtWaUNZMDVlRjYxQ2Ewc3FzNEI0?=
 =?utf-8?B?c2RaMGdZcXJaSnNJRk9pWmpPYTh1UWx0R2MxMnMvRlpRYk5OYW5qMjkzUEpw?=
 =?utf-8?B?WCs0UUt1MElkUXlEZnBocHp4Y0pSTTNYNFlSendXZDlaS1hkNW1qTkM0TVk3?=
 =?utf-8?B?bG9SUWNKR0xqRlV5K3FvblB6Q0xvK29WY3JQSGduVkU3bzhFVlNiK1BsMnV1?=
 =?utf-8?B?eitMcnVRbGIyZmVUc3JkV0RiOGg3K3pHMStKbUMxcHQ3SzhXaVhNZS8yUDlh?=
 =?utf-8?B?eWFCclpXY2NiaUZXUnphcUs3UURiTlBqbFE5TFBhbHd6cGtaTEdnVnZKZENC?=
 =?utf-8?B?NVFHN3hJNFh0ZEtSVW1GTk5rZWRyU0lJVEcwd1FHUEVmSi9SN1h2UXR0azhV?=
 =?utf-8?B?bkNrUzNDVXlYL3h6c0lSWjdScUJqUU1vWHMvWnVVT0JLalp3TkMzb21pak5a?=
 =?utf-8?B?bVJTWGRtdkhLUFJjY2xUS2lPSkw4QnNYUEU1M2psSmQ3Nzg2SFIzZURueTVJ?=
 =?utf-8?B?SDY2UlpXVjl3N09IYkgrZkFNc25ZMXRzR3VDRWRFWmhSRGRUY1cwWUgyOFRL?=
 =?utf-8?B?TFd0TXpkS3lqR0lSUTR3UzNSL1JOMkdwMVVtSjBYN0xCVTYxVGpFTTltSnpl?=
 =?utf-8?B?dlZlSEh0WVZzb2V5bTFyVXBxVUdXWkYxbEJNUFZEWGpPakExRlVFbVh4eVVB?=
 =?utf-8?B?VGM0Qzg2aThSL1lRL3J3ckpYS0oxRGVYY0xmQkR2ZVlwSGZQeFhYV3RNMmF2?=
 =?utf-8?B?enRncU9odEhVei9Fd1ZibTQxZG9iakVHd3JKY0tkckUwYk1xWC91YjFTc25P?=
 =?utf-8?B?TjFKbUhlNS9KeDBaR3hTcHJmdUJmTDFsUUh5cFAxRzNlNGJ3MVJBczgyWVJX?=
 =?utf-8?B?K3FsRXpSTWNVY0Q0d28vT3kza0NDVEk0YThra1hKS1JPOVJMdk02YlFMc3Ir?=
 =?utf-8?B?V1MxL09lazdJRzQ4M1JERUhaeENCUmZpWTRLQm9ud05OZk9VVFh5eWpNOTI1?=
 =?utf-8?B?a0hKcWR4eTVBVnp5SGFTRDlhV2VFdko0TzF5bnMzTllFTXlIMC9wajJrUUx3?=
 =?utf-8?B?R1IvbnZjWUhXRy9CWmVPTEl5OTNoeUJKb3lyZGs5M3d3cHZkWUd0WnAwVHd5?=
 =?utf-8?B?TGdxM1RoOFVxbFVEWEYvcFBlTWpPV0VXalpySmQ0bXcxRW0vMGRoSXR6Y3A5?=
 =?utf-8?B?MERzN2o0WUhwMTVaL3ExUnZaM25tVEhRTDltQ2xOTWs4TmlhL2VVRWhUL1dO?=
 =?utf-8?B?UWF4T0R4S2JsbkErK2haRlNMS05xblA5YnZ3VkdHYmlOSi9JU0JROU1XVHRQ?=
 =?utf-8?B?c0pBc1dhb1I5WjlTS1oyMXc4dGsyWGJMZnVjTXhUT1YxNjRWVTRQNFI5K09P?=
 =?utf-8?B?czZOUDMzMWJxUDh6RGRsMTYxT3Z3c2hvTEE5dXNnZUdhZnQxUHI5UWVBbFNi?=
 =?utf-8?B?Z2xSbzZFRlFqRTJ0Zy9pSDFvbTNzVitTTFJwV2YwV0xWUzlYT3lwdUIyMmhI?=
 =?utf-8?B?QURIeTVNc1NUbVVxeGoyQWJuTVF1REFZRTE0cW03eENSUlNNcmh3UT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23b6f696-2791-4767-432d-08df60133c88
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB5778.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 10:06:24.7803
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FbDcIDh1B9ZlPhHk/VHjLYNZ7GvH1YqZm8he313FuPOY/dOoerqEHgEFbv8gdY/m5V0jJ9pXXTxMFFFXv4M+/g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR03MB7460

Hi Brian,

On 6/27/2026 12:32 AM, Brian Masney wrote:
> The existing support for disabling unused clks runs in the late initcall
> stage, and it has been known for a long time that this is broken since
> it runs too early in the boot up process. It doesn't work for kernel
> modules, and it also doesn't work if all of the consumers haven't fully
> probed yet. Folks have long recommended to boot certain platforms with
> clk_ignore_unused to work around issues with disabling unused clks.
> 
> This series fixes this by adding support for sync_state to the clk
> subsystem.
> 
> Changes in v3:
> - Allow multiple sync_state callbacks in the driver core via a new
>    helper dev_add_sync_state(). This allows dropping changes to the QC
>    drivers that already have a sync_state callback since everything can
>    coexist without changes. This also makes it so that this can coexist
>    with the pmdomain subsystem.
> - Only show "clk: Not disabling unused clocks" message once.
> - Add Tested-by from Neil and Xuyang
> - Link to v2: https://lore.kernel.org/linux-clk/20260616-clk-sync-state-v2-0-15f82c64d95c@redhat.com/
> 
> Changes in v2:
> - Split out clk-cbf-8996.c into it's own patch, and don't call
>    qcom_cc_sync_state().
> - Clarify comment above call to dev_set_drv_sync_state() about
>    the -EBUSY.
> - Added Tested-by from Jens
> - Link to v1: https://lore.kernel.org/r/20260603-clk-sync-state-v1-0-457120eed200@redhat.com
> 
> Signed-off-by: Brian Masney <bmasney@redhat.com>
> ---
> Brian Masney (4):
>        driver: core: introduce dev_add_sync_state()
>        pmdomain: core: migrate to dev_add_sync_state()
>        driver: core: remove dev_set_drv_sync_state()
>        clk: implement sync_state support
> 
>   drivers/base/base.h     |  7 +++++
>   drivers/base/core.c     | 29 ++++++++++++++++++
>   drivers/clk/clk.c       | 78 ++++++++++++++++++++++++++++++++++++++++---------
>   drivers/pmdomain/core.c |  4 +--
>   include/linux/clk.h     | 14 +++++++++
>   include/linux/device.h  | 21 +++++++------
>   6 files changed, 127 insertions(+), 26 deletions(-)
> ---
> base-commit: 6c94b38b83a04c43ea49004275f0391404051093
> change-id: 20260626-clk-sync-state-ad008829a689
> 
> Best regards,

To speed up boot, many of our platforms (e.g. Android) load most drivers 
(including clock controller drivers) as modules. As a result, the 
existing late_initcall-based clk_disable_unused() may run before these 
modules are loaded, leaving unused clocks unhandled.

During a recent project upgrade, I took the opportunity to test this 
patchset and confirmed that it works as expected and addresses the 
issues we previously encountered.

Tested-by: Chuan Liu <chuan.liu@amlogic.com> # AML-S905X5 AML-S905X5M

-- 
Best regards,
Chuan

