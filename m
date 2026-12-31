Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798694046;
	b=paIQhAo3HZYW35ZMcxj+s3Me/s8pDX/gYvlWbEmjf+Eerb5Pq8sTAUWC+xX/4xSPesju
	 vaMw57g07QgYsP1dtYbvYGA+vK2d1IQTdYBhKDBRTGGhwxzkZlO8aa8OWZSZNuZjNCeoe
	 FDwxPIz5waHwoOLMHvUE+DBxBqPrqAToBFQomF6BLX+um3AYq2+pxC7a14seCdNWfDL89
	 tXFXPMP07OWyvXNNnvpZEyUDCYQzB33saC1cO+fRhbIJ6B7AEWFlhLK2b8Tnnu0QRNgiL
	 aza7CYaBvGqW6RD6cd9jRqOJcl0MN9a0LCQm3QaWOcN06NXEkE20dkBkt0/Kk8jeNLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798694046;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=zoUxBEJmE4RbTt46/XIrnczWk9gba8yC5LOliRND5vI=;
	b=rKNBDI6PZ6/T2LvLxKurgG8Nc+3rpneV8NmbTSDmKj8xPYdzpoDy8NAdSDlJnv9VaR/e
	 Ny08w+SOBuNzNaCTlfq4fnLBrEQ21Fsb/bVbmM/aOot6dB4xlLQUrLdcblRiNl9ycvHu+
	 Yd6JDXk/vIxxUDSv+GN+OP5vXH6r+qEOizaXO2ttxOFZGgOCBlG6nTGrrNiif8v3G+NLC
	 EJE0babokHnIRqxg183p1ar4+7lHFips0Oy7Tgl5Q2JAQ33C/Z4iBMLg1FJX9CQwHCuRU
	 EmXjindWgni8LEftcSxakqSeSGbKsB5l5M7OB+0yAY+ql4UTs1jFEHs5w60HErEQj2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CNImXFXg;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4FE4606A683;
	Thu, 31 Dec 2026 05:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4FE4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CNImXFXg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798694045; x=1830230045;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=zoUxBEJmE4RbTt46/XIrnczWk9gba8yC5LOliRND5vI=;
  b=CNImXFXgQRwPPovXF/d50PfcRsp5p60eIVYnDCyodtS8G32qYdHgfAi0
   b/9VsVi8v5REHNgk3HQQKN1Yc7VdmTJmV4G7IwrElkKo/FTiEitub9xvC
   wTiWa+T4pLDxGLHOXGcE+8RYNeQB3F1V/YtTlbOLcs8s00loK/HHpkZkx
   y2HN274+9Ez7RN0dVVd/XeZ+XWqemXht0JDuMKI+TF7r6J7wu4Oh2o5kM
   3RRiYRNCQmPtuj0HFu33pXth/31eOkVDmeDvHPZ/wPv4742SLNEQGTjHQ
   UBhB6+ixEmixZ+15suqaM45EJUsUbj77P4qRtFBjGBloz8fQxbgJ5itBk
   w==;
X-CSE-ConnectionGUID: GqlBEnJYTv2CpWHYr6FHuw==
X-CSE-MsgGUID: pfsNLO7QSvyBUuRDFGE8Aw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7526495"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7526495"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 21:14:04 -0800
X-CSE-ConnectionGUID: rKwX7zK7Sg+PjeDGvOvjcg==
X-CSE-MsgGUID: 9SaGE0TUQC6iFdeKY5qf9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20870179"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 21:14:01 -0800
Date: Thu, 31 Dec 2026 13:13:58 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Marco Elver <elver@google.com>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	Vlastimil Babka <vbabka@kernel.org>,
	GONG Ruiqi <gongruiqi1@huawei.com>, Harry Yoo <harry@kernel.org>,
	linux-kbuild@vger.kernel.org, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, kasan-dev@googlegroups.com,
	yi1.lai@intel.com
Subject: [linus:master] [slab]  feb662d916:
 vmalloc_error:size#,vm_struct_allocation_failed,mode:#(GFP_KERNEL|__GFP_ZERO),nodemask=
Message-ID: <20261231040651.6009c259-lkp@intel.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline


Hello,

kernel test robot noticed "vmalloc_error:size#,vm_struct_allocation_failed,mode:#(GFP_KERNEL|__GFP_ZERO),nodemask=" on:

commit: feb662d9168b63e1d4c02671ec96005410c6f3ce ("slab: support for compiler-assisted type-based slab cache partitioning") https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git master

[test failed on linux-next/master 7fb701e686ca2395cb196a473617499557d0e56c]

in testcase: trinity
version: 
with following parameters:

	runtime: 300s
	group: group-01
	nr_groups: 5


config: i386-randconfig-2200-20261123
compiler: gcc-14
test machine: qemu-system-i386 -enable-kvm -cpu Haswell-noTSX,enforce,lm=off -smp 4 -m 4G

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261231040651.6009c259-lkp@intel.com


[ 48.468980][ T80]
[ 49.265364][ T1] init: tty4 main process (1359) terminated with status 1
[ 49.268855][ T1] init: tty4 main process ended, respawning
[ 49.320257][ T1] init: tty5 main process (1376) terminated with status 1
[ 49.322302][ T1] init: tty5 main process ended, respawning
[ 49.333240][ T1] init: tty3 main process (1378) terminated with status 1
[ 49.335258][ T1] init: tty3 main process ended, respawning
[ 49.343168][ T1] vmalloc_node_range for size 16384 failed: Address range restricted to 0xf7bfe000 - 0xff3fe000
[ 49.347118][ T1] init: vmalloc error: size 8932, vm_struct allocation failed, mode:0xdc0(GFP_KERNEL|__GFP_ZERO), nodemask=(null)
[ 49.356781][ T1] CPU: 0 UID: 0 PID: 1 Comm: init Not tainted 7.1.0-rc3-00001-gfeb662d9168b #1 PREEMPT
[ 49.359324][ T1] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[ 49.362006][ T1] Call Trace:
[ 49.362836][ T1] dump_stack_lvl+0x32/0x64
[ 49.364004][ T1] dump_stack+0xd/0x14
[ 49.365103][ T1] warn_alloc+0x89/0xec
[ 49.366160][ T1] __vmalloc_node_range_noprof+0x68/0xe0
[ 49.367617][ T1] __vmalloc_node_noprof+0x45/0x50
[ 49.368936][ T1] ? n_tty_open+0x11/0x88
[ 49.370058][ T1] vzalloc_noprof+0x17/0x20
[ 49.371197][ T1] ? n_tty_open+0x11/0x88
[ 49.372294][ T1] n_tty_open+0x11/0x88
[ 49.373386][ T1] tty_ldisc_open+0x2d/0x44
[ 49.374554][ T1] tty_ldisc_setup+0x26/0x40
[ 49.375750][ T1] tty_init_dev+0xc6/0x138
[ 49.377085][ T1] tty_init_dev+0x1e/0x28
[ 49.378230][ T1] ptmx_open+0x8b/0x148
[ 49.379307][ T1] ? pty_close+0x160/0x160
[ 49.380447][ T1] chrdev_open+0x10d/0x134
[ 49.381604][ T1] ? cdev_put+0x14/0x14
[ 49.382676][ T1] do_dentry_open+0x1a3/0x2f8
[ 49.383887][ T1] ? cdev_put+0x14/0x14
[ 49.385012][ T1] vfs_open+0x1b/0x40
[ 49.386041][ T1] do_open+0x1dd/0x290
[ 49.387096][ T1] path_openat+0xf4/0x140
[ 49.388218][ T1] do_file_open+0x8d/0xd4
[ 49.389457][ T1] ? __this_cpu_preempt_check+0xf/0x18
[ 49.390914][ T1] ? _raw_spin_unlock+0x22/0x38
[ 49.392166][ T1] ? alloc_fd+0xf6/0x108
[ 49.393308][ T1] do_sys_openat2+0x43/0x80
[ 49.394472][ T1] ? proc_sched_show_task+0x474/0x658
[ 49.395868][ T1] do_sys_open+0x25/0x30
[ 49.401723][ T1] __ia32_sys_open+0x17/0x20
[ 49.402953][ T1] ia32_sys_call+0x48/0x1110
[ 49.404242][ T1] __do_fast_syscall_32+0x1d1/0x308
[ 49.405637][ T1] ? do_fast_syscall_32+0x28/0x50
[ 49.407028][ T1] ? __this_cpu_preempt_check+0xf/0x18
[ 49.408459][ T1] ? lockdep_hardirqs_on+0xdc/0x10c
[ 49.409878][ T1] ? __do_fast_syscall_32+0x2f9/0x308
[ 49.411288][ T1] ? fdput_pos+0x19/0x20
[ 49.412400][ T1] ? do_fast_syscall_32+0x28/0x50
[ 49.413762][ T1] ? __this_cpu_preempt_check+0xf/0x18
[ 49.415221][ T1] ? lockdep_hardirqs_on+0xdc/0x10c
[ 49.419082][ T1] ? __do_fast_syscall_32+0x2f9/0x308
[ 49.420543][ T1] ? __up_read+0x1b0/0x1cc
[ 49.421705][ T1] ? do_fast_syscall_32+0x28/0x50
[ 49.423055][ T1] ? trace_hardirqs_off+0x69/0x98
[ 49.424520][ T1] ? preempt_latency_start+0x1e/0x54
[ 49.425903][ T1] ? __do_fast_syscall_32+0x45/0x308
[ 49.427301][ T1] do_fast_syscall_32+0x28/0x50
[ 49.428559][ T1] do_SYSENTER_32+0x15/0x1c
[ 49.429810][ T1] entry_SYSENTER_32+0x98/0xf8
[ 49.431047][ T1] EIP: 0xb7f804c4
[ 49.431988][ T1] Code: e3 ff 0f 00 00 89 19 85 d2 74 05 c1 e8 0c 89 02 8b 5d fc 31 c0 c9 31 d2 31 c9 c3 90 90 90 8d 76 00 51 52 55 89 e5 0f 34 cd 80 <5d> 5a 59 c3 90 8d 76 00 58 b8 77 00 00 00 cd 80 0f 0b 90 90 b8 ad
[ 49.437185][ T1] EAX: ffffffda EBX: b7eb9b60 ECX: 00000102 EDX: 004eac20
[ 49.439031][ T1] ESI: 00000000 EDI: 0051fd80 EBP: bff6bcd8 ESP: bff699d8
[ 49.440912][ T1] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 007b EFLAGS: 00000246
[ 49.478084][ T80] [main] 566215 iterations. [F:486394 S:79818 HI:143797]
[ 49.478096][ T80]
[ 49.509141][ T1] Mem-Info:
[ 49.511790][ T1] active_anon:2374 inactive_anon:19302 isolated_anon:0
[ 49.511790][ T1] active_file:0 inactive_file:0 isolated_file:0
[ 49.511790][ T1] unevictable:89077 dirty:0 writeback:0
[ 49.511790][ T1] slab_reclaimable:13200 slab_unreclaimable:4886
[ 49.511790][ T1] mapped:9132 shmem:5057 pagetables:273
[ 49.511790][ T1] sec_pagetables:0 bounce:0
[ 49.511790][ T1] kernel_misc_reclaimable:0
[ 49.511790][ T1] free:603082 free_pcp:0 free_cma:0
[ 49.511790][ T1] active_anon:2374 inactive_anon:19302 isolated_anon:0
[ 49.511790][ T1] active_file:0 inactive_file:0 isolated_file:0
[ 49.511790][ T1] unevictable:89077 dirty:0 writeback:0
[ 49.511790][ T1] slab_reclaimable:13200 slab_unreclaimable:4886
[ 49.511790][ T1] mapped:9132 shmem:5057 pagetables:273
[ 49.511790][ T1] sec_pagetables:0 bounce:0
[ 49.511790][ T1] kernel_misc_reclaimable:0
[ 49.511790][ T1] free:603082 free_pcp:0 free_cma:0
[ 49.511790][ T1] active_anon:2374 inactive_anon:19302 isolated_anon:0
[ 49.511790][ T1] active_file:0 inactive_file:0 isolated_file:0
[ 49.511790][ T1] unevictable:89077 dirty:0 writeback:0
[ 49.511790][ T1] slab_reclaimable:13200 slab_unreclaimable:4886
[ 49.511790][ T1] mapped:9132 shmem:5057 pagetables:273
[ 49.511790][ T1] sec_pagetables:0 bounce:0
[ 49.511790][ T1] kernel_misc_reclaimable:0
[ 49.511790][ T1] free:603082 free_pcp:0 free_cma:0
[ 49.540078][ T1] Node 0 active_anon:9496kB inactive_anon:77208kB active_file:0kB inactive_file:0kB unevictable:356308kB isolated(anon):0kB isolated(file):0kB mapped:36528kB dirty:0kB writeback:0kB shmem:20228kB kernel_stack:640kB pagetables:1092kB sec_pagetables:0kB all_unreclaimable? no Balloon:0kB gpu_active:0kB gpu_reclaim:0kB
[ 49.559797][ T1] Normal free:725372kB boost:0kB min:3456kB low:4320kB high:5184kB reserved_highatomic:0KB free_highatomic:0KB active_anon:0kB inactive_anon:0kB active_file:0kB inactive_file:0kB unevictable:8168kB writepending:0kB zspages:0kB present:904816kB managed:850976kB mlocked:0kB bounce:0kB free_pcp:0kB local_pcp:0kB free_cma:0kB
[ 49.578804][ T1] lowmem_reserve[]: 0 17503 17503
[ 49.583423][ T1] Normal: 174kB (UM) 58kB (UM) 516kB (UM) 432kB (M) 564kB (UME) 16128kB (UME) 13256kB (UME) 11512kB (UM) 131024kB (UM) 62048kB (UM) 168*4096kB (M) = 725372kB
[ 49.610167][ T1] 94107 total pagecache pages
[ 49.611470][ T1] 786302 pages RAM
[ 49.612475][ T1] 560098 pages HighMem/MovableOnly
[ 49.616779][ T1] 13460 pages reserved
[ 49.617982][ T1] ptm ptm2: ldisc open failed (-12), clearing slot 2
[ 49.626959][ T1] init: Failed to create pty - disabling logging for job
[ 49.629022][ T1] init: Temporary process spawn error: Cannot allocate memory
[ 49.646968][ T1] init: tty2 main process (1383) terminated with status 1
[ 49.649001][ T1] init: tty2 main process ended, respawning
[ 49.655606][ T1] init: tty6 main process (1386) terminated with status 1
[ 49.660402][ T1] init: tty6 main process ended, respawning
[ 50.484648][ T80] [main] 584268 iterations. [F:501901 S:82364 HI:148089]
[ 50.484662][ T80]


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261231/20261231040651.6009c259-lkp@intel.com


--
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


