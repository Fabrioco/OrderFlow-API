import { Injectable } from '@nestjs/common';
import { PrismaService } from './modules/prisma/prisma.service';

@Injectable()
export class AppService {
  constructor(readonly prisma: PrismaService) {}
  getHello(): string {
    return 'Hello World!';
  }

  getDatabaseHealth() {
    return this.prisma.tenantUser.count();
  }
}
